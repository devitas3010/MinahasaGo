import 'dart:math';
import 'package:serverpod/serverpod.dart';

import '../../../generated/protocol.dart';

class GroupService {
  final Session session;
  GroupService(this.session);

  String _currentUserIdentifierOrThrow() {
    final auth = session.authenticated;
    final userIdentifier = auth?.userIdentifier;
    if (userIdentifier == null) {
      throw Exception('UNAUTHENTICATED');
    }
    return userIdentifier;
  }

  String _generateJoinCode({int length = 6}) {
    const alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final r = Random.secure();
    return List.generate(
      length,
      (_) => alphabet[r.nextInt(alphabet.length)],
    ).join();
  }

  Future<TourGroup> createGroup({required String name}) async {
    final owner = _currentUserIdentifierOrThrow();

    for (var attempt = 0; attempt < 10; attempt++) {
      final code = _generateJoinCode();

      final group = TourGroup(
        name: name,
        joinCode: code,
        ownerUserIdentifier: owner,
        createdAt: DateTime.now().toUtc(),
      );

      try {
        final inserted = await TourGroup.db.insertRow(session, group);

        await GroupMember.db.insertRow(
          session,
          GroupMember(
            groupId: inserted.id!,
            userIdentifier: owner,
            role: GroupRole.owner,
            joinedAt: DateTime.now().toUtc(),
            leftAt: null,
          ),
        );

        return inserted;
      } on DatabaseException catch (e) {
        final msg = e.toString().toLowerCase();
        if (msg.contains('unique') && msg.contains('joincode')) {
          continue; // collision joinCode, retry
        }
        rethrow;
      }
    }

    throw Exception('FAILED_TO_GENERATE_UNIQUE_JOIN_CODE');
  }

  Future<TourGroup> joinGroup({required String joinCode}) async {
    final user = _currentUserIdentifierOrThrow();

    final groups = await TourGroup.db.find(
      session,
      where: (t) => t.joinCode.equals(joinCode),
      limit: 1,
    );
    if (groups.isEmpty) throw Exception('GROUP_NOT_FOUND');
    final group = groups.first;

    final members = await GroupMember.db.find(
      session,
      where: (m) => m.groupId.equals(group.id!) & m.userIdentifier.equals(user),
      limit: 1,
    );

    if (members.isEmpty) {
      await GroupMember.db.insertRow(
        session,
        GroupMember(
          groupId: group.id!,
          userIdentifier: user,
          role: GroupRole.member,
          joinedAt: DateTime.now().toUtc(),
          leftAt: null,
        ),
      );
      return group;
    }

    final row = members.first;
    if (row.leftAt != null) {
      row.leftAt = null;
      await GroupMember.db.updateRow(session, row);
    }

    return group;
  }

  Future<LeaveGroupResult> leaveGroup({required int groupId}) async {
    final user = session.authenticated?.userIdentifier;
    if (user == null) {
      return LeaveGroupResult(
        ok: false,
        code: 'UNAUTHENTICATED',
        message: 'User belum login.',
      );
    }

    final members = await GroupMember.db.find(
      session,
      where: (m) => m.groupId.equals(groupId) & m.userIdentifier.equals(user),
      limit: 1,
    );

    if (members.isEmpty) {
      return LeaveGroupResult(
        ok: false,
        code: 'NOT_A_MEMBER',
        message: 'Kamu bukan anggota group ini.',
      );
    }

    final me = members.first;

    // Rule bisnis: owner tidak boleh leave jika masih ada member aktif lain
    if (me.role == GroupRole.owner) {
      final activeOthers = await GroupMember.db.find(
        session,
        where: (m) =>
            m.groupId.equals(groupId) &
            m.leftAt.equals(null) &
            m.userIdentifier.notEquals(user),
        limit: 1,
      );

      if (activeOthers.isNotEmpty) {
        return LeaveGroupResult(
          ok: false,
          code: 'OWNER_CANNOT_LEAVE_WITH_ACTIVE_MEMBERS',
          message: 'Owner tidak bisa keluar sebelum semua anggota lain leave.',
        );
      }
    }

    // Idempotent: kalau sudah leave, tetap ok
    if (me.leftAt != null) {
      return LeaveGroupResult(ok: true);
    }

    me.leftAt = DateTime.now().toUtc();
    await GroupMember.db.updateRow(session, me);

    return LeaveGroupResult(ok: true);
  }

  Future<MyActiveGroup?> getMyActiveGroup() async {
    final user = session.authenticated?.userIdentifier;
    if (user == null) return null;

    // Cari membership aktif terbaru (leftAt == null)
    final rows = await GroupMember.db.find(
      session,
      where: (m) => m.userIdentifier.equals(user) & m.leftAt.equals(null),
      orderBy: (m) => m.joinedAt,
      orderDescending: true,
      limit: 1,
    );

    if (rows.isEmpty) return null;

    final me = rows.first;

    final group = await TourGroup.db.findById(session, me.groupId);
    if (group == null || group.id == null) return null;

    return MyActiveGroup(
      groupId: group.id!,
      name: group.name ?? '',
      joinCode: group.joinCode,
      role: me.role,
    );
  }

  static String locationChannel(int groupId) => 'group:$groupId:locations';

  Future<void> assertCanSubscribeLocation({required int groupId}) async {
    final me = _currentUserIdentifierOrThrow();

    final myMember = await GroupMember.db.findFirstRow(
      session,
      where: (m) =>
          m.groupId.equals(groupId) &
          m.userIdentifier.equals(me) &
          m.leftAt.equals(null),
    );

    if (myMember == null) {
      throw Exception('NOT_IN_GROUP');
    }
  }

  Future<void> updateMyLocation({
    required int groupId,
    required double lat,
    required double lon,
    double? heading,
    double? speed,
  }) async {
    final me = _currentUserIdentifierOrThrow();

    // pastikan member aktif
    final myMember = await GroupMember.db.findFirstRow(
      session,
      where: (m) =>
          m.groupId.equals(groupId) &
          m.userIdentifier.equals(me) &
          m.leftAt.equals(null),
    );

    if (myMember == null) {
      throw Exception('NOT_IN_GROUP');
    }

    final evt = GroupLocationUpdate(
      groupId: groupId,
      userIdentifier: me,
      lat: lat,
      lon: lon,
      heading: heading,
      speed: speed,
      updatedAt: DateTime.now().toUtc(),
    );

    await session.messages.postMessage(locationChannel(groupId), evt);
  }

  Future<List<GroupLocationUpdate>> getLastKnownLocations({
    required int groupId,
  }) async {
    final rows = await MemberLocation.db.find(
      session,
      where: (t) => t.groupId.equals(groupId),
    );

    return rows.map((m) {
      return GroupLocationUpdate(
        groupId: groupId,
        userIdentifier: m.userId.toString(),
        lat: m.lat,
        lon: m.lon,
        heading: m.heading,
        speed: m.speed,
        updatedAt: m.updatedAt,
      );
    }).toList();
  }
}

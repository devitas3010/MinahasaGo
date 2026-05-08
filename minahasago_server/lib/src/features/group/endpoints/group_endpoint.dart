import 'package:serverpod/serverpod.dart';

import '../../../generated/protocol.dart';
import '../services/group_service.dart';

class GroupEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // ---------- Phase 1: Data & Endpoint (sudah ada) ----------
  Future<TourGroup> createGroup(
    Session session, {
    required String name,
  }) async {
    final service = GroupService(session);
    return service.createGroup(name: name);
  }

  Future<TourGroup> joinGroup(
    Session session, {
    required String joinCode,
  }) async {
    final service = GroupService(session);
    return service.joinGroup(joinCode: joinCode);
  }

  Future<LeaveGroupResult> leaveGroup(
    Session session, {
    required int groupId,
  }) async {
    final service = GroupService(session);
    return service.leaveGroup(groupId: groupId);
  }

  Future<MyActiveGroup?> getMyActiveGroup(Session session) async {
    final service = GroupService(session);
    return service.getMyActiveGroup();
  }

  // ---------- Sprint 6: Realtime lokasi anggota ----------
  /// Client kirim lokasi dirinya (server akan broadcast ke member lain).
  Future<bool> updateMyLocation(
    Session session, {
    required int groupId,
    required double lat,
    required double lng,
    double? heading,
    double? speed,
  }) async {
    final service = GroupService(session);
    await service.updateMyLocation(
      groupId: groupId,
      lat: lat,
      lon: lng, // NOTE: server pakai "lon"
      heading: heading,
      speed: speed,
    );
    return true;
  }

  Stream<GroupLocationUpdate> subscribeLocations(
    Session session, {
    required int groupId,
  }) async* {
    final service = GroupService(session);

    await service.assertCanSubscribeLocation(groupId: groupId);

    // ✅ 1) SNAPSHOT AWAL (POSISI TERAKHIR)
    final snapshot = await service.getLastKnownLocations(groupId: groupId);
    for (final evt in snapshot) {
      yield evt;
    }

    // ✅ 2) LIVE STREAM
    final channel = GroupService.locationChannel(groupId);
    final stream = session.messages.createStream<GroupLocationUpdate>(channel);

    await for (final msg in stream) {
      yield msg;
    }
  }
}

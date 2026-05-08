/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import 'group_role.dart' as _i2;

abstract class GroupMember
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  GroupMember._({
    this.id,
    required this.groupId,
    required this.userIdentifier,
    required this.role,
    required this.joinedAt,
    this.leftAt,
  });

  factory GroupMember({
    int? id,
    required int groupId,
    required String userIdentifier,
    required _i2.GroupRole role,
    required DateTime joinedAt,
    DateTime? leftAt,
  }) = _GroupMemberImpl;

  factory GroupMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroupMember(
      id: jsonSerialization['id'] as int?,
      groupId: jsonSerialization['groupId'] as int,
      userIdentifier: jsonSerialization['userIdentifier'] as String,
      role: _i2.GroupRole.fromJson((jsonSerialization['role'] as String)),
      joinedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
      leftAt: jsonSerialization['leftAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['leftAt']),
    );
  }

  static final t = GroupMemberTable();

  static const db = GroupMemberRepository._();

  @override
  int? id;

  int groupId;

  String userIdentifier;

  _i2.GroupRole role;

  DateTime joinedAt;

  DateTime? leftAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [GroupMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  GroupMember copyWith({
    int? id,
    int? groupId,
    String? userIdentifier,
    _i2.GroupRole? role,
    DateTime? joinedAt,
    DateTime? leftAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupMember',
      if (id != null) 'id': id,
      'groupId': groupId,
      'userIdentifier': userIdentifier,
      'role': role.toJson(),
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroupMember',
      if (id != null) 'id': id,
      'groupId': groupId,
      'userIdentifier': userIdentifier,
      'role': role.toJson(),
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
    };
  }

  static GroupMemberInclude include() {
    return GroupMemberInclude._();
  }

  static GroupMemberIncludeList includeList({
    _i1.WhereExpressionBuilder<GroupMemberTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<GroupMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<GroupMemberTable>? orderByList,
    GroupMemberInclude? include,
  }) {
    return GroupMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GroupMember.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(GroupMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GroupMemberImpl extends GroupMember {
  _GroupMemberImpl({
    int? id,
    required int groupId,
    required String userIdentifier,
    required _i2.GroupRole role,
    required DateTime joinedAt,
    DateTime? leftAt,
  }) : super._(
         id: id,
         groupId: groupId,
         userIdentifier: userIdentifier,
         role: role,
         joinedAt: joinedAt,
         leftAt: leftAt,
       );

  /// Returns a shallow copy of this [GroupMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  GroupMember copyWith({
    Object? id = _Undefined,
    int? groupId,
    String? userIdentifier,
    _i2.GroupRole? role,
    DateTime? joinedAt,
    Object? leftAt = _Undefined,
  }) {
    return GroupMember(
      id: id is int? ? id : this.id,
      groupId: groupId ?? this.groupId,
      userIdentifier: userIdentifier ?? this.userIdentifier,
      role: role ?? this.role,
      joinedAt: joinedAt ?? this.joinedAt,
      leftAt: leftAt is DateTime? ? leftAt : this.leftAt,
    );
  }
}

class GroupMemberUpdateTable extends _i1.UpdateTable<GroupMemberTable> {
  GroupMemberUpdateTable(super.table);

  _i1.ColumnValue<int, int> groupId(int value) => _i1.ColumnValue(
    table.groupId,
    value,
  );

  _i1.ColumnValue<String, String> userIdentifier(String value) =>
      _i1.ColumnValue(
        table.userIdentifier,
        value,
      );

  _i1.ColumnValue<_i2.GroupRole, _i2.GroupRole> role(_i2.GroupRole value) =>
      _i1.ColumnValue(
        table.role,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _i1.ColumnValue(
        table.joinedAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> leftAt(DateTime? value) =>
      _i1.ColumnValue(
        table.leftAt,
        value,
      );
}

class GroupMemberTable extends _i1.Table<int?> {
  GroupMemberTable({super.tableRelation}) : super(tableName: 'group_member') {
    updateTable = GroupMemberUpdateTable(this);
    groupId = _i1.ColumnInt(
      'groupId',
      this,
    );
    userIdentifier = _i1.ColumnString(
      'userIdentifier',
      this,
    );
    role = _i1.ColumnEnum(
      'role',
      this,
      _i1.EnumSerialization.byName,
    );
    joinedAt = _i1.ColumnDateTime(
      'joinedAt',
      this,
    );
    leftAt = _i1.ColumnDateTime(
      'leftAt',
      this,
    );
  }

  late final GroupMemberUpdateTable updateTable;

  late final _i1.ColumnInt groupId;

  late final _i1.ColumnString userIdentifier;

  late final _i1.ColumnEnum<_i2.GroupRole> role;

  late final _i1.ColumnDateTime joinedAt;

  late final _i1.ColumnDateTime leftAt;

  @override
  List<_i1.Column> get columns => [
    id,
    groupId,
    userIdentifier,
    role,
    joinedAt,
    leftAt,
  ];
}

class GroupMemberInclude extends _i1.IncludeObject {
  GroupMemberInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => GroupMember.t;
}

class GroupMemberIncludeList extends _i1.IncludeList {
  GroupMemberIncludeList._({
    _i1.WhereExpressionBuilder<GroupMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GroupMember.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => GroupMember.t;
}

class GroupMemberRepository {
  const GroupMemberRepository._();

  /// Returns a list of [GroupMember]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<GroupMember>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<GroupMemberTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<GroupMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<GroupMemberTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<GroupMember>(
      where: where?.call(GroupMember.t),
      orderBy: orderBy?.call(GroupMember.t),
      orderByList: orderByList?.call(GroupMember.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [GroupMember] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<GroupMember?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<GroupMemberTable>? where,
    int? offset,
    _i1.OrderByBuilder<GroupMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<GroupMemberTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<GroupMember>(
      where: where?.call(GroupMember.t),
      orderBy: orderBy?.call(GroupMember.t),
      orderByList: orderByList?.call(GroupMember.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [GroupMember] by its [id] or null if no such row exists.
  Future<GroupMember?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<GroupMember>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [GroupMember]s in the list and returns the inserted rows.
  ///
  /// The returned [GroupMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<GroupMember>> insert(
    _i1.Session session,
    List<GroupMember> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<GroupMember>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [GroupMember] and returns the inserted row.
  ///
  /// The returned [GroupMember] will have its `id` field set.
  Future<GroupMember> insertRow(
    _i1.Session session,
    GroupMember row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<GroupMember>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [GroupMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<GroupMember>> update(
    _i1.Session session,
    List<GroupMember> rows, {
    _i1.ColumnSelections<GroupMemberTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<GroupMember>(
      rows,
      columns: columns?.call(GroupMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GroupMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GroupMember> updateRow(
    _i1.Session session,
    GroupMember row, {
    _i1.ColumnSelections<GroupMemberTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<GroupMember>(
      row,
      columns: columns?.call(GroupMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GroupMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GroupMember?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<GroupMemberUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<GroupMember>(
      id,
      columnValues: columnValues(GroupMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GroupMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<GroupMember>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<GroupMemberUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<GroupMemberTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<GroupMemberTable>? orderBy,
    _i1.OrderByListBuilder<GroupMemberTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<GroupMember>(
      columnValues: columnValues(GroupMember.t.updateTable),
      where: where(GroupMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GroupMember.t),
      orderByList: orderByList?.call(GroupMember.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [GroupMember]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<GroupMember>> delete(
    _i1.Session session,
    List<GroupMember> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<GroupMember>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [GroupMember].
  Future<GroupMember> deleteRow(
    _i1.Session session,
    GroupMember row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GroupMember>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<GroupMember>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<GroupMemberTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<GroupMember>(
      where: where(GroupMember.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<GroupMemberTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<GroupMember>(
      where: where?.call(GroupMember.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

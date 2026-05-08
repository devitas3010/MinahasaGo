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

abstract class TourGroup
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  TourGroup._({
    this.id,
    this.name,
    required this.joinCode,
    required this.ownerUserIdentifier,
    required this.createdAt,
  });

  factory TourGroup({
    int? id,
    String? name,
    required String joinCode,
    required String ownerUserIdentifier,
    required DateTime createdAt,
  }) = _TourGroupImpl;

  factory TourGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return TourGroup(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String?,
      joinCode: jsonSerialization['joinCode'] as String,
      ownerUserIdentifier: jsonSerialization['ownerUserIdentifier'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = TourGroupTable();

  static const db = TourGroupRepository._();

  @override
  int? id;

  String? name;

  String joinCode;

  String ownerUserIdentifier;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [TourGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  TourGroup copyWith({
    int? id,
    String? name,
    String? joinCode,
    String? ownerUserIdentifier,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TourGroup',
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      'joinCode': joinCode,
      'ownerUserIdentifier': ownerUserIdentifier,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TourGroup',
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      'joinCode': joinCode,
      'ownerUserIdentifier': ownerUserIdentifier,
      'createdAt': createdAt.toJson(),
    };
  }

  static TourGroupInclude include() {
    return TourGroupInclude._();
  }

  static TourGroupIncludeList includeList({
    _i1.WhereExpressionBuilder<TourGroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TourGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TourGroupTable>? orderByList,
    TourGroupInclude? include,
  }) {
    return TourGroupIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TourGroup.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(TourGroup.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TourGroupImpl extends TourGroup {
  _TourGroupImpl({
    int? id,
    String? name,
    required String joinCode,
    required String ownerUserIdentifier,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         joinCode: joinCode,
         ownerUserIdentifier: ownerUserIdentifier,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TourGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  TourGroup copyWith({
    Object? id = _Undefined,
    Object? name = _Undefined,
    String? joinCode,
    String? ownerUserIdentifier,
    DateTime? createdAt,
  }) {
    return TourGroup(
      id: id is int? ? id : this.id,
      name: name is String? ? name : this.name,
      joinCode: joinCode ?? this.joinCode,
      ownerUserIdentifier: ownerUserIdentifier ?? this.ownerUserIdentifier,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class TourGroupUpdateTable extends _i1.UpdateTable<TourGroupTable> {
  TourGroupUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String? value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> joinCode(String value) => _i1.ColumnValue(
    table.joinCode,
    value,
  );

  _i1.ColumnValue<String, String> ownerUserIdentifier(String value) =>
      _i1.ColumnValue(
        table.ownerUserIdentifier,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class TourGroupTable extends _i1.Table<int?> {
  TourGroupTable({super.tableRelation}) : super(tableName: 'tour_group') {
    updateTable = TourGroupUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    joinCode = _i1.ColumnString(
      'joinCode',
      this,
    );
    ownerUserIdentifier = _i1.ColumnString(
      'ownerUserIdentifier',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final TourGroupUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnString joinCode;

  late final _i1.ColumnString ownerUserIdentifier;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    joinCode,
    ownerUserIdentifier,
    createdAt,
  ];
}

class TourGroupInclude extends _i1.IncludeObject {
  TourGroupInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => TourGroup.t;
}

class TourGroupIncludeList extends _i1.IncludeList {
  TourGroupIncludeList._({
    _i1.WhereExpressionBuilder<TourGroupTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TourGroup.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => TourGroup.t;
}

class TourGroupRepository {
  const TourGroupRepository._();

  /// Returns a list of [TourGroup]s matching the given query parameters.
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
  Future<List<TourGroup>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<TourGroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TourGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TourGroupTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<TourGroup>(
      where: where?.call(TourGroup.t),
      orderBy: orderBy?.call(TourGroup.t),
      orderByList: orderByList?.call(TourGroup.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [TourGroup] matching the given query parameters.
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
  Future<TourGroup?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<TourGroupTable>? where,
    int? offset,
    _i1.OrderByBuilder<TourGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TourGroupTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<TourGroup>(
      where: where?.call(TourGroup.t),
      orderBy: orderBy?.call(TourGroup.t),
      orderByList: orderByList?.call(TourGroup.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [TourGroup] by its [id] or null if no such row exists.
  Future<TourGroup?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<TourGroup>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [TourGroup]s in the list and returns the inserted rows.
  ///
  /// The returned [TourGroup]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<TourGroup>> insert(
    _i1.Session session,
    List<TourGroup> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<TourGroup>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [TourGroup] and returns the inserted row.
  ///
  /// The returned [TourGroup] will have its `id` field set.
  Future<TourGroup> insertRow(
    _i1.Session session,
    TourGroup row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<TourGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [TourGroup]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<TourGroup>> update(
    _i1.Session session,
    List<TourGroup> rows, {
    _i1.ColumnSelections<TourGroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<TourGroup>(
      rows,
      columns: columns?.call(TourGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TourGroup]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TourGroup> updateRow(
    _i1.Session session,
    TourGroup row, {
    _i1.ColumnSelections<TourGroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<TourGroup>(
      row,
      columns: columns?.call(TourGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TourGroup] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TourGroup?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<TourGroupUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<TourGroup>(
      id,
      columnValues: columnValues(TourGroup.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TourGroup]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<TourGroup>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<TourGroupUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<TourGroupTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TourGroupTable>? orderBy,
    _i1.OrderByListBuilder<TourGroupTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<TourGroup>(
      columnValues: columnValues(TourGroup.t.updateTable),
      where: where(TourGroup.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TourGroup.t),
      orderByList: orderByList?.call(TourGroup.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [TourGroup]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<TourGroup>> delete(
    _i1.Session session,
    List<TourGroup> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<TourGroup>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [TourGroup].
  Future<TourGroup> deleteRow(
    _i1.Session session,
    TourGroup row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TourGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<TourGroup>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<TourGroupTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<TourGroup>(
      where: where(TourGroup.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<TourGroupTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<TourGroup>(
      where: where?.call(TourGroup.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

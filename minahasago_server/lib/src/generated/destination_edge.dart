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

abstract class DestinationEdge
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  DestinationEdge._({
    this.id,
    required this.fromId,
    required this.toId,
    required this.distanceKm,
  });

  factory DestinationEdge({
    int? id,
    required int fromId,
    required int toId,
    required double distanceKm,
  }) = _DestinationEdgeImpl;

  factory DestinationEdge.fromJson(Map<String, dynamic> jsonSerialization) {
    return DestinationEdge(
      id: jsonSerialization['id'] as int?,
      fromId: jsonSerialization['fromId'] as int,
      toId: jsonSerialization['toId'] as int,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
    );
  }

  static final t = DestinationEdgeTable();

  static const db = DestinationEdgeRepository._();

  @override
  int? id;

  int fromId;

  int toId;

  double distanceKm;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [DestinationEdge]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DestinationEdge copyWith({
    int? id,
    int? fromId,
    int? toId,
    double? distanceKm,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DestinationEdge',
      if (id != null) 'id': id,
      'fromId': fromId,
      'toId': toId,
      'distanceKm': distanceKm,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DestinationEdge',
      if (id != null) 'id': id,
      'fromId': fromId,
      'toId': toId,
      'distanceKm': distanceKm,
    };
  }

  static DestinationEdgeInclude include() {
    return DestinationEdgeInclude._();
  }

  static DestinationEdgeIncludeList includeList({
    _i1.WhereExpressionBuilder<DestinationEdgeTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DestinationEdgeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DestinationEdgeTable>? orderByList,
    DestinationEdgeInclude? include,
  }) {
    return DestinationEdgeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DestinationEdge.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(DestinationEdge.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DestinationEdgeImpl extends DestinationEdge {
  _DestinationEdgeImpl({
    int? id,
    required int fromId,
    required int toId,
    required double distanceKm,
  }) : super._(
         id: id,
         fromId: fromId,
         toId: toId,
         distanceKm: distanceKm,
       );

  /// Returns a shallow copy of this [DestinationEdge]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DestinationEdge copyWith({
    Object? id = _Undefined,
    int? fromId,
    int? toId,
    double? distanceKm,
  }) {
    return DestinationEdge(
      id: id is int? ? id : this.id,
      fromId: fromId ?? this.fromId,
      toId: toId ?? this.toId,
      distanceKm: distanceKm ?? this.distanceKm,
    );
  }
}

class DestinationEdgeUpdateTable extends _i1.UpdateTable<DestinationEdgeTable> {
  DestinationEdgeUpdateTable(super.table);

  _i1.ColumnValue<int, int> fromId(int value) => _i1.ColumnValue(
    table.fromId,
    value,
  );

  _i1.ColumnValue<int, int> toId(int value) => _i1.ColumnValue(
    table.toId,
    value,
  );

  _i1.ColumnValue<double, double> distanceKm(double value) => _i1.ColumnValue(
    table.distanceKm,
    value,
  );
}

class DestinationEdgeTable extends _i1.Table<int?> {
  DestinationEdgeTable({super.tableRelation})
    : super(tableName: 'destination_edge') {
    updateTable = DestinationEdgeUpdateTable(this);
    fromId = _i1.ColumnInt(
      'fromId',
      this,
    );
    toId = _i1.ColumnInt(
      'toId',
      this,
    );
    distanceKm = _i1.ColumnDouble(
      'distanceKm',
      this,
    );
  }

  late final DestinationEdgeUpdateTable updateTable;

  late final _i1.ColumnInt fromId;

  late final _i1.ColumnInt toId;

  late final _i1.ColumnDouble distanceKm;

  @override
  List<_i1.Column> get columns => [
    id,
    fromId,
    toId,
    distanceKm,
  ];
}

class DestinationEdgeInclude extends _i1.IncludeObject {
  DestinationEdgeInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => DestinationEdge.t;
}

class DestinationEdgeIncludeList extends _i1.IncludeList {
  DestinationEdgeIncludeList._({
    _i1.WhereExpressionBuilder<DestinationEdgeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DestinationEdge.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => DestinationEdge.t;
}

class DestinationEdgeRepository {
  const DestinationEdgeRepository._();

  /// Returns a list of [DestinationEdge]s matching the given query parameters.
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
  Future<List<DestinationEdge>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DestinationEdgeTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DestinationEdgeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DestinationEdgeTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<DestinationEdge>(
      where: where?.call(DestinationEdge.t),
      orderBy: orderBy?.call(DestinationEdge.t),
      orderByList: orderByList?.call(DestinationEdge.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [DestinationEdge] matching the given query parameters.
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
  Future<DestinationEdge?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DestinationEdgeTable>? where,
    int? offset,
    _i1.OrderByBuilder<DestinationEdgeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DestinationEdgeTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<DestinationEdge>(
      where: where?.call(DestinationEdge.t),
      orderBy: orderBy?.call(DestinationEdge.t),
      orderByList: orderByList?.call(DestinationEdge.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [DestinationEdge] by its [id] or null if no such row exists.
  Future<DestinationEdge?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<DestinationEdge>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [DestinationEdge]s in the list and returns the inserted rows.
  ///
  /// The returned [DestinationEdge]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<DestinationEdge>> insert(
    _i1.Session session,
    List<DestinationEdge> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<DestinationEdge>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [DestinationEdge] and returns the inserted row.
  ///
  /// The returned [DestinationEdge] will have its `id` field set.
  Future<DestinationEdge> insertRow(
    _i1.Session session,
    DestinationEdge row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<DestinationEdge>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [DestinationEdge]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<DestinationEdge>> update(
    _i1.Session session,
    List<DestinationEdge> rows, {
    _i1.ColumnSelections<DestinationEdgeTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<DestinationEdge>(
      rows,
      columns: columns?.call(DestinationEdge.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DestinationEdge]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DestinationEdge> updateRow(
    _i1.Session session,
    DestinationEdge row, {
    _i1.ColumnSelections<DestinationEdgeTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<DestinationEdge>(
      row,
      columns: columns?.call(DestinationEdge.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DestinationEdge] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DestinationEdge?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<DestinationEdgeUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<DestinationEdge>(
      id,
      columnValues: columnValues(DestinationEdge.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DestinationEdge]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<DestinationEdge>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<DestinationEdgeUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<DestinationEdgeTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DestinationEdgeTable>? orderBy,
    _i1.OrderByListBuilder<DestinationEdgeTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<DestinationEdge>(
      columnValues: columnValues(DestinationEdge.t.updateTable),
      where: where(DestinationEdge.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DestinationEdge.t),
      orderByList: orderByList?.call(DestinationEdge.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [DestinationEdge]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<DestinationEdge>> delete(
    _i1.Session session,
    List<DestinationEdge> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<DestinationEdge>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [DestinationEdge].
  Future<DestinationEdge> deleteRow(
    _i1.Session session,
    DestinationEdge row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DestinationEdge>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<DestinationEdge>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<DestinationEdgeTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<DestinationEdge>(
      where: where(DestinationEdge.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<DestinationEdgeTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<DestinationEdge>(
      where: where?.call(DestinationEdge.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

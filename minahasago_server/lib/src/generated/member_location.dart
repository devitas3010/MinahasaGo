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

abstract class MemberLocation
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  MemberLocation._({
    this.id,
    required this.groupId,
    required this.userId,
    required this.lat,
    required this.lon,
    this.accuracy,
    this.heading,
    this.speed,
    required this.updatedAt,
  });

  factory MemberLocation({
    int? id,
    required int groupId,
    required int userId,
    required double lat,
    required double lon,
    double? accuracy,
    double? heading,
    double? speed,
    required DateTime updatedAt,
  }) = _MemberLocationImpl;

  factory MemberLocation.fromJson(Map<String, dynamic> jsonSerialization) {
    return MemberLocation(
      id: jsonSerialization['id'] as int?,
      groupId: jsonSerialization['groupId'] as int,
      userId: jsonSerialization['userId'] as int,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lon: (jsonSerialization['lon'] as num).toDouble(),
      accuracy: (jsonSerialization['accuracy'] as num?)?.toDouble(),
      heading: (jsonSerialization['heading'] as num?)?.toDouble(),
      speed: (jsonSerialization['speed'] as num?)?.toDouble(),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = MemberLocationTable();

  static const db = MemberLocationRepository._();

  @override
  int? id;

  int groupId;

  int userId;

  double lat;

  double lon;

  double? accuracy;

  double? heading;

  double? speed;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [MemberLocation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  MemberLocation copyWith({
    int? id,
    int? groupId,
    int? userId,
    double? lat,
    double? lon,
    double? accuracy,
    double? heading,
    double? speed,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MemberLocation',
      if (id != null) 'id': id,
      'groupId': groupId,
      'userId': userId,
      'lat': lat,
      'lon': lon,
      if (accuracy != null) 'accuracy': accuracy,
      if (heading != null) 'heading': heading,
      if (speed != null) 'speed': speed,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MemberLocation',
      if (id != null) 'id': id,
      'groupId': groupId,
      'userId': userId,
      'lat': lat,
      'lon': lon,
      if (accuracy != null) 'accuracy': accuracy,
      if (heading != null) 'heading': heading,
      if (speed != null) 'speed': speed,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static MemberLocationInclude include() {
    return MemberLocationInclude._();
  }

  static MemberLocationIncludeList includeList({
    _i1.WhereExpressionBuilder<MemberLocationTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MemberLocationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MemberLocationTable>? orderByList,
    MemberLocationInclude? include,
  }) {
    return MemberLocationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MemberLocation.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(MemberLocation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MemberLocationImpl extends MemberLocation {
  _MemberLocationImpl({
    int? id,
    required int groupId,
    required int userId,
    required double lat,
    required double lon,
    double? accuracy,
    double? heading,
    double? speed,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         groupId: groupId,
         userId: userId,
         lat: lat,
         lon: lon,
         accuracy: accuracy,
         heading: heading,
         speed: speed,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [MemberLocation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  MemberLocation copyWith({
    Object? id = _Undefined,
    int? groupId,
    int? userId,
    double? lat,
    double? lon,
    Object? accuracy = _Undefined,
    Object? heading = _Undefined,
    Object? speed = _Undefined,
    DateTime? updatedAt,
  }) {
    return MemberLocation(
      id: id is int? ? id : this.id,
      groupId: groupId ?? this.groupId,
      userId: userId ?? this.userId,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      accuracy: accuracy is double? ? accuracy : this.accuracy,
      heading: heading is double? ? heading : this.heading,
      speed: speed is double? ? speed : this.speed,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class MemberLocationUpdateTable extends _i1.UpdateTable<MemberLocationTable> {
  MemberLocationUpdateTable(super.table);

  _i1.ColumnValue<int, int> groupId(int value) => _i1.ColumnValue(
    table.groupId,
    value,
  );

  _i1.ColumnValue<int, int> userId(int value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<double, double> lat(double value) => _i1.ColumnValue(
    table.lat,
    value,
  );

  _i1.ColumnValue<double, double> lon(double value) => _i1.ColumnValue(
    table.lon,
    value,
  );

  _i1.ColumnValue<double, double> accuracy(double? value) => _i1.ColumnValue(
    table.accuracy,
    value,
  );

  _i1.ColumnValue<double, double> heading(double? value) => _i1.ColumnValue(
    table.heading,
    value,
  );

  _i1.ColumnValue<double, double> speed(double? value) => _i1.ColumnValue(
    table.speed,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class MemberLocationTable extends _i1.Table<int?> {
  MemberLocationTable({super.tableRelation})
    : super(tableName: 'member_location') {
    updateTable = MemberLocationUpdateTable(this);
    groupId = _i1.ColumnInt(
      'groupId',
      this,
    );
    userId = _i1.ColumnInt(
      'userId',
      this,
    );
    lat = _i1.ColumnDouble(
      'lat',
      this,
    );
    lon = _i1.ColumnDouble(
      'lon',
      this,
    );
    accuracy = _i1.ColumnDouble(
      'accuracy',
      this,
    );
    heading = _i1.ColumnDouble(
      'heading',
      this,
    );
    speed = _i1.ColumnDouble(
      'speed',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final MemberLocationUpdateTable updateTable;

  late final _i1.ColumnInt groupId;

  late final _i1.ColumnInt userId;

  late final _i1.ColumnDouble lat;

  late final _i1.ColumnDouble lon;

  late final _i1.ColumnDouble accuracy;

  late final _i1.ColumnDouble heading;

  late final _i1.ColumnDouble speed;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    groupId,
    userId,
    lat,
    lon,
    accuracy,
    heading,
    speed,
    updatedAt,
  ];
}

class MemberLocationInclude extends _i1.IncludeObject {
  MemberLocationInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => MemberLocation.t;
}

class MemberLocationIncludeList extends _i1.IncludeList {
  MemberLocationIncludeList._({
    _i1.WhereExpressionBuilder<MemberLocationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MemberLocation.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => MemberLocation.t;
}

class MemberLocationRepository {
  const MemberLocationRepository._();

  /// Returns a list of [MemberLocation]s matching the given query parameters.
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
  Future<List<MemberLocation>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MemberLocationTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MemberLocationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MemberLocationTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<MemberLocation>(
      where: where?.call(MemberLocation.t),
      orderBy: orderBy?.call(MemberLocation.t),
      orderByList: orderByList?.call(MemberLocation.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [MemberLocation] matching the given query parameters.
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
  Future<MemberLocation?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MemberLocationTable>? where,
    int? offset,
    _i1.OrderByBuilder<MemberLocationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MemberLocationTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<MemberLocation>(
      where: where?.call(MemberLocation.t),
      orderBy: orderBy?.call(MemberLocation.t),
      orderByList: orderByList?.call(MemberLocation.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [MemberLocation] by its [id] or null if no such row exists.
  Future<MemberLocation?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<MemberLocation>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [MemberLocation]s in the list and returns the inserted rows.
  ///
  /// The returned [MemberLocation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<MemberLocation>> insert(
    _i1.Session session,
    List<MemberLocation> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<MemberLocation>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [MemberLocation] and returns the inserted row.
  ///
  /// The returned [MemberLocation] will have its `id` field set.
  Future<MemberLocation> insertRow(
    _i1.Session session,
    MemberLocation row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<MemberLocation>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [MemberLocation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<MemberLocation>> update(
    _i1.Session session,
    List<MemberLocation> rows, {
    _i1.ColumnSelections<MemberLocationTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<MemberLocation>(
      rows,
      columns: columns?.call(MemberLocation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MemberLocation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MemberLocation> updateRow(
    _i1.Session session,
    MemberLocation row, {
    _i1.ColumnSelections<MemberLocationTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<MemberLocation>(
      row,
      columns: columns?.call(MemberLocation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MemberLocation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MemberLocation?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<MemberLocationUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<MemberLocation>(
      id,
      columnValues: columnValues(MemberLocation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MemberLocation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<MemberLocation>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<MemberLocationUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<MemberLocationTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MemberLocationTable>? orderBy,
    _i1.OrderByListBuilder<MemberLocationTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<MemberLocation>(
      columnValues: columnValues(MemberLocation.t.updateTable),
      where: where(MemberLocation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MemberLocation.t),
      orderByList: orderByList?.call(MemberLocation.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [MemberLocation]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<MemberLocation>> delete(
    _i1.Session session,
    List<MemberLocation> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<MemberLocation>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [MemberLocation].
  Future<MemberLocation> deleteRow(
    _i1.Session session,
    MemberLocation row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MemberLocation>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<MemberLocation>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<MemberLocationTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<MemberLocation>(
      where: where(MemberLocation.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MemberLocationTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<MemberLocation>(
      where: where?.call(MemberLocation.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

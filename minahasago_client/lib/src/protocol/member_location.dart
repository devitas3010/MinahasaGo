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
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class MemberLocation implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int groupId;

  int userId;

  double lat;

  double lon;

  double? accuracy;

  double? heading;

  double? speed;

  DateTime updatedAt;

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

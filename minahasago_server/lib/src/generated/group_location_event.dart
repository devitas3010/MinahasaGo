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

abstract class GroupLocationEvent
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  GroupLocationEvent._({
    required this.groupId,
    required this.userId,
    required this.displayName,
    required this.lat,
    required this.lon,
    required this.updatedAt,
    this.accuracy,
    this.heading,
    this.speed,
  });

  factory GroupLocationEvent({
    required int groupId,
    required int userId,
    required String displayName,
    required double lat,
    required double lon,
    required DateTime updatedAt,
    double? accuracy,
    double? heading,
    double? speed,
  }) = _GroupLocationEventImpl;

  factory GroupLocationEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroupLocationEvent(
      groupId: jsonSerialization['groupId'] as int,
      userId: jsonSerialization['userId'] as int,
      displayName: jsonSerialization['displayName'] as String,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lon: (jsonSerialization['lon'] as num).toDouble(),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      accuracy: (jsonSerialization['accuracy'] as num?)?.toDouble(),
      heading: (jsonSerialization['heading'] as num?)?.toDouble(),
      speed: (jsonSerialization['speed'] as num?)?.toDouble(),
    );
  }

  int groupId;

  int userId;

  String displayName;

  double lat;

  double lon;

  DateTime updatedAt;

  double? accuracy;

  double? heading;

  double? speed;

  /// Returns a shallow copy of this [GroupLocationEvent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  GroupLocationEvent copyWith({
    int? groupId,
    int? userId,
    String? displayName,
    double? lat,
    double? lon,
    DateTime? updatedAt,
    double? accuracy,
    double? heading,
    double? speed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupLocationEvent',
      'groupId': groupId,
      'userId': userId,
      'displayName': displayName,
      'lat': lat,
      'lon': lon,
      'updatedAt': updatedAt.toJson(),
      if (accuracy != null) 'accuracy': accuracy,
      if (heading != null) 'heading': heading,
      if (speed != null) 'speed': speed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroupLocationEvent',
      'groupId': groupId,
      'userId': userId,
      'displayName': displayName,
      'lat': lat,
      'lon': lon,
      'updatedAt': updatedAt.toJson(),
      if (accuracy != null) 'accuracy': accuracy,
      if (heading != null) 'heading': heading,
      if (speed != null) 'speed': speed,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GroupLocationEventImpl extends GroupLocationEvent {
  _GroupLocationEventImpl({
    required int groupId,
    required int userId,
    required String displayName,
    required double lat,
    required double lon,
    required DateTime updatedAt,
    double? accuracy,
    double? heading,
    double? speed,
  }) : super._(
         groupId: groupId,
         userId: userId,
         displayName: displayName,
         lat: lat,
         lon: lon,
         updatedAt: updatedAt,
         accuracy: accuracy,
         heading: heading,
         speed: speed,
       );

  /// Returns a shallow copy of this [GroupLocationEvent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  GroupLocationEvent copyWith({
    int? groupId,
    int? userId,
    String? displayName,
    double? lat,
    double? lon,
    DateTime? updatedAt,
    Object? accuracy = _Undefined,
    Object? heading = _Undefined,
    Object? speed = _Undefined,
  }) {
    return GroupLocationEvent(
      groupId: groupId ?? this.groupId,
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      updatedAt: updatedAt ?? this.updatedAt,
      accuracy: accuracy is double? ? accuracy : this.accuracy,
      heading: heading is double? ? heading : this.heading,
      speed: speed is double? ? speed : this.speed,
    );
  }
}

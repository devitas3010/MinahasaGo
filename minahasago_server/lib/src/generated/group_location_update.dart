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

abstract class GroupLocationUpdate
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  GroupLocationUpdate._({
    required this.groupId,
    required this.userIdentifier,
    required this.lat,
    required this.lon,
    this.heading,
    this.speed,
    required this.updatedAt,
  });

  factory GroupLocationUpdate({
    required int groupId,
    required String userIdentifier,
    required double lat,
    required double lon,
    double? heading,
    double? speed,
    required DateTime updatedAt,
  }) = _GroupLocationUpdateImpl;

  factory GroupLocationUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroupLocationUpdate(
      groupId: jsonSerialization['groupId'] as int,
      userIdentifier: jsonSerialization['userIdentifier'] as String,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lon: (jsonSerialization['lon'] as num).toDouble(),
      heading: (jsonSerialization['heading'] as num?)?.toDouble(),
      speed: (jsonSerialization['speed'] as num?)?.toDouble(),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  int groupId;

  String userIdentifier;

  double lat;

  double lon;

  double? heading;

  double? speed;

  DateTime updatedAt;

  /// Returns a shallow copy of this [GroupLocationUpdate]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  GroupLocationUpdate copyWith({
    int? groupId,
    String? userIdentifier,
    double? lat,
    double? lon,
    double? heading,
    double? speed,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupLocationUpdate',
      'groupId': groupId,
      'userIdentifier': userIdentifier,
      'lat': lat,
      'lon': lon,
      if (heading != null) 'heading': heading,
      if (speed != null) 'speed': speed,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroupLocationUpdate',
      'groupId': groupId,
      'userIdentifier': userIdentifier,
      'lat': lat,
      'lon': lon,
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

class _GroupLocationUpdateImpl extends GroupLocationUpdate {
  _GroupLocationUpdateImpl({
    required int groupId,
    required String userIdentifier,
    required double lat,
    required double lon,
    double? heading,
    double? speed,
    required DateTime updatedAt,
  }) : super._(
         groupId: groupId,
         userIdentifier: userIdentifier,
         lat: lat,
         lon: lon,
         heading: heading,
         speed: speed,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [GroupLocationUpdate]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  GroupLocationUpdate copyWith({
    int? groupId,
    String? userIdentifier,
    double? lat,
    double? lon,
    Object? heading = _Undefined,
    Object? speed = _Undefined,
    DateTime? updatedAt,
  }) {
    return GroupLocationUpdate(
      groupId: groupId ?? this.groupId,
      userIdentifier: userIdentifier ?? this.userIdentifier,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      heading: heading is double? ? heading : this.heading,
      speed: speed is double? ? speed : this.speed,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

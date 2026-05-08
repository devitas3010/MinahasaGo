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

abstract class DestinationEdge implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int fromId;

  int toId;

  double distanceKm;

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

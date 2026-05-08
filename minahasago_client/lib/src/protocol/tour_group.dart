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

abstract class TourGroup implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String? name;

  String joinCode;

  String ownerUserIdentifier;

  DateTime createdAt;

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

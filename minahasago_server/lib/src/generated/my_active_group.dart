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

abstract class MyActiveGroup
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  MyActiveGroup._({
    required this.groupId,
    required this.name,
    required this.joinCode,
    required this.role,
  });

  factory MyActiveGroup({
    required int groupId,
    required String name,
    required String joinCode,
    required _i2.GroupRole role,
  }) = _MyActiveGroupImpl;

  factory MyActiveGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return MyActiveGroup(
      groupId: jsonSerialization['groupId'] as int,
      name: jsonSerialization['name'] as String,
      joinCode: jsonSerialization['joinCode'] as String,
      role: _i2.GroupRole.fromJson((jsonSerialization['role'] as String)),
    );
  }

  int groupId;

  String name;

  String joinCode;

  _i2.GroupRole role;

  /// Returns a shallow copy of this [MyActiveGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  MyActiveGroup copyWith({
    int? groupId,
    String? name,
    String? joinCode,
    _i2.GroupRole? role,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MyActiveGroup',
      'groupId': groupId,
      'name': name,
      'joinCode': joinCode,
      'role': role.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MyActiveGroup',
      'groupId': groupId,
      'name': name,
      'joinCode': joinCode,
      'role': role.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _MyActiveGroupImpl extends MyActiveGroup {
  _MyActiveGroupImpl({
    required int groupId,
    required String name,
    required String joinCode,
    required _i2.GroupRole role,
  }) : super._(
         groupId: groupId,
         name: name,
         joinCode: joinCode,
         role: role,
       );

  /// Returns a shallow copy of this [MyActiveGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  MyActiveGroup copyWith({
    int? groupId,
    String? name,
    String? joinCode,
    _i2.GroupRole? role,
  }) {
    return MyActiveGroup(
      groupId: groupId ?? this.groupId,
      name: name ?? this.name,
      joinCode: joinCode ?? this.joinCode,
      role: role ?? this.role,
    );
  }
}

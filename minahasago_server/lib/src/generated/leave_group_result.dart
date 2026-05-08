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

abstract class LeaveGroupResult
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  LeaveGroupResult._({
    required this.ok,
    this.code,
    this.message,
  });

  factory LeaveGroupResult({
    required bool ok,
    String? code,
    String? message,
  }) = _LeaveGroupResultImpl;

  factory LeaveGroupResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return LeaveGroupResult(
      ok: jsonSerialization['ok'] as bool,
      code: jsonSerialization['code'] as String?,
      message: jsonSerialization['message'] as String?,
    );
  }

  bool ok;

  String? code;

  String? message;

  /// Returns a shallow copy of this [LeaveGroupResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  LeaveGroupResult copyWith({
    bool? ok,
    String? code,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LeaveGroupResult',
      'ok': ok,
      if (code != null) 'code': code,
      if (message != null) 'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LeaveGroupResult',
      'ok': ok,
      if (code != null) 'code': code,
      if (message != null) 'message': message,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LeaveGroupResultImpl extends LeaveGroupResult {
  _LeaveGroupResultImpl({
    required bool ok,
    String? code,
    String? message,
  }) : super._(
         ok: ok,
         code: code,
         message: message,
       );

  /// Returns a shallow copy of this [LeaveGroupResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  LeaveGroupResult copyWith({
    bool? ok,
    Object? code = _Undefined,
    Object? message = _Undefined,
  }) {
    return LeaveGroupResult(
      ok: ok ?? this.ok,
      code: code is String? ? code : this.code,
      message: message is String? ? message : this.message,
    );
  }
}

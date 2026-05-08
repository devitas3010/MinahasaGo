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
import 'package:minahasago_server/src/generated/protocol.dart' as _i2;

abstract class RouteResult
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  RouteResult._({
    required this.pathIds,
    required this.totalDistanceKm,
    required this.reachable,
    this.message,
  });

  factory RouteResult({
    required List<int> pathIds,
    required double totalDistanceKm,
    required bool reachable,
    String? message,
  }) = _RouteResultImpl;

  factory RouteResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return RouteResult(
      pathIds: _i2.Protocol().deserialize<List<int>>(
        jsonSerialization['pathIds'],
      ),
      totalDistanceKm: (jsonSerialization['totalDistanceKm'] as num).toDouble(),
      reachable: jsonSerialization['reachable'] as bool,
      message: jsonSerialization['message'] as String?,
    );
  }

  List<int> pathIds;

  double totalDistanceKm;

  bool reachable;

  String? message;

  /// Returns a shallow copy of this [RouteResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RouteResult copyWith({
    List<int>? pathIds,
    double? totalDistanceKm,
    bool? reachable,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RouteResult',
      'pathIds': pathIds.toJson(),
      'totalDistanceKm': totalDistanceKm,
      'reachable': reachable,
      if (message != null) 'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RouteResult',
      'pathIds': pathIds.toJson(),
      'totalDistanceKm': totalDistanceKm,
      'reachable': reachable,
      if (message != null) 'message': message,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RouteResultImpl extends RouteResult {
  _RouteResultImpl({
    required List<int> pathIds,
    required double totalDistanceKm,
    required bool reachable,
    String? message,
  }) : super._(
         pathIds: pathIds,
         totalDistanceKm: totalDistanceKm,
         reachable: reachable,
         message: message,
       );

  /// Returns a shallow copy of this [RouteResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RouteResult copyWith({
    List<int>? pathIds,
    double? totalDistanceKm,
    bool? reachable,
    Object? message = _Undefined,
  }) {
    return RouteResult(
      pathIds: pathIds ?? this.pathIds.map((e0) => e0).toList(),
      totalDistanceKm: totalDistanceKm ?? this.totalDistanceKm,
      reachable: reachable ?? this.reachable,
      message: message is String? ? message : this.message,
    );
  }
}

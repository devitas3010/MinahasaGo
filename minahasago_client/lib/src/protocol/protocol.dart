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
import 'destination.dart' as _i2;
import 'destination_edge.dart' as _i3;
import 'greetings/greeting.dart' as _i4;
import 'group_location_event.dart' as _i5;
import 'group_location_update.dart' as _i6;
import 'group_role.dart' as _i7;
import 'leave_group_result.dart' as _i8;
import 'member_location.dart' as _i9;
import 'my_active_group.dart' as _i10;
import 'route_result.dart' as _i11;
import 'tour_group.dart' as _i12;
import 'tour_group_member.dart' as _i13;
import 'user_role.dart' as _i14;
import 'package:minahasago_client/src/protocol/destination.dart' as _i15;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i16;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i17;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i18;
export 'destination.dart';
export 'destination_edge.dart';
export 'greetings/greeting.dart';
export 'group_location_event.dart';
export 'group_location_update.dart';
export 'group_role.dart';
export 'leave_group_result.dart';
export 'member_location.dart';
export 'my_active_group.dart';
export 'route_result.dart';
export 'tour_group.dart';
export 'tour_group_member.dart';
export 'user_role.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.Destination) {
      return _i2.Destination.fromJson(data) as T;
    }
    if (t == _i3.DestinationEdge) {
      return _i3.DestinationEdge.fromJson(data) as T;
    }
    if (t == _i4.Greeting) {
      return _i4.Greeting.fromJson(data) as T;
    }
    if (t == _i5.GroupLocationEvent) {
      return _i5.GroupLocationEvent.fromJson(data) as T;
    }
    if (t == _i6.GroupLocationUpdate) {
      return _i6.GroupLocationUpdate.fromJson(data) as T;
    }
    if (t == _i7.GroupRole) {
      return _i7.GroupRole.fromJson(data) as T;
    }
    if (t == _i8.LeaveGroupResult) {
      return _i8.LeaveGroupResult.fromJson(data) as T;
    }
    if (t == _i9.MemberLocation) {
      return _i9.MemberLocation.fromJson(data) as T;
    }
    if (t == _i10.MyActiveGroup) {
      return _i10.MyActiveGroup.fromJson(data) as T;
    }
    if (t == _i11.RouteResult) {
      return _i11.RouteResult.fromJson(data) as T;
    }
    if (t == _i12.TourGroup) {
      return _i12.TourGroup.fromJson(data) as T;
    }
    if (t == _i13.GroupMember) {
      return _i13.GroupMember.fromJson(data) as T;
    }
    if (t == _i14.UserRole) {
      return _i14.UserRole.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Destination?>()) {
      return (data != null ? _i2.Destination.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.DestinationEdge?>()) {
      return (data != null ? _i3.DestinationEdge.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Greeting?>()) {
      return (data != null ? _i4.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.GroupLocationEvent?>()) {
      return (data != null ? _i5.GroupLocationEvent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.GroupLocationUpdate?>()) {
      return (data != null ? _i6.GroupLocationUpdate.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i7.GroupRole?>()) {
      return (data != null ? _i7.GroupRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.LeaveGroupResult?>()) {
      return (data != null ? _i8.LeaveGroupResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.MemberLocation?>()) {
      return (data != null ? _i9.MemberLocation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.MyActiveGroup?>()) {
      return (data != null ? _i10.MyActiveGroup.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.RouteResult?>()) {
      return (data != null ? _i11.RouteResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.TourGroup?>()) {
      return (data != null ? _i12.TourGroup.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.GroupMember?>()) {
      return (data != null ? _i13.GroupMember.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.UserRole?>()) {
      return (data != null ? _i14.UserRole.fromJson(data) : null) as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i15.Destination>) {
      return (data as List)
              .map((e) => deserialize<_i15.Destination>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    try {
      return _i16.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i17.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i18.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.Destination => 'Destination',
      _i3.DestinationEdge => 'DestinationEdge',
      _i4.Greeting => 'Greeting',
      _i5.GroupLocationEvent => 'GroupLocationEvent',
      _i6.GroupLocationUpdate => 'GroupLocationUpdate',
      _i7.GroupRole => 'GroupRole',
      _i8.LeaveGroupResult => 'LeaveGroupResult',
      _i9.MemberLocation => 'MemberLocation',
      _i10.MyActiveGroup => 'MyActiveGroup',
      _i11.RouteResult => 'RouteResult',
      _i12.TourGroup => 'TourGroup',
      _i13.GroupMember => 'GroupMember',
      _i14.UserRole => 'UserRole',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('minahasago.', '');
    }

    switch (data) {
      case _i2.Destination():
        return 'Destination';
      case _i3.DestinationEdge():
        return 'DestinationEdge';
      case _i4.Greeting():
        return 'Greeting';
      case _i5.GroupLocationEvent():
        return 'GroupLocationEvent';
      case _i6.GroupLocationUpdate():
        return 'GroupLocationUpdate';
      case _i7.GroupRole():
        return 'GroupRole';
      case _i8.LeaveGroupResult():
        return 'LeaveGroupResult';
      case _i9.MemberLocation():
        return 'MemberLocation';
      case _i10.MyActiveGroup():
        return 'MyActiveGroup';
      case _i11.RouteResult():
        return 'RouteResult';
      case _i12.TourGroup():
        return 'TourGroup';
      case _i13.GroupMember():
        return 'GroupMember';
      case _i14.UserRole():
        return 'UserRole';
    }
    className = _i16.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth.$className';
    }
    className = _i17.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i18.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Destination') {
      return deserialize<_i2.Destination>(data['data']);
    }
    if (dataClassName == 'DestinationEdge') {
      return deserialize<_i3.DestinationEdge>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i4.Greeting>(data['data']);
    }
    if (dataClassName == 'GroupLocationEvent') {
      return deserialize<_i5.GroupLocationEvent>(data['data']);
    }
    if (dataClassName == 'GroupLocationUpdate') {
      return deserialize<_i6.GroupLocationUpdate>(data['data']);
    }
    if (dataClassName == 'GroupRole') {
      return deserialize<_i7.GroupRole>(data['data']);
    }
    if (dataClassName == 'LeaveGroupResult') {
      return deserialize<_i8.LeaveGroupResult>(data['data']);
    }
    if (dataClassName == 'MemberLocation') {
      return deserialize<_i9.MemberLocation>(data['data']);
    }
    if (dataClassName == 'MyActiveGroup') {
      return deserialize<_i10.MyActiveGroup>(data['data']);
    }
    if (dataClassName == 'RouteResult') {
      return deserialize<_i11.RouteResult>(data['data']);
    }
    if (dataClassName == 'TourGroup') {
      return deserialize<_i12.TourGroup>(data['data']);
    }
    if (dataClassName == 'GroupMember') {
      return deserialize<_i13.GroupMember>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_i14.UserRole>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth.')) {
      data['className'] = dataClassName.substring(15);
      return _i16.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i17.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i18.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i16.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i17.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i18.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

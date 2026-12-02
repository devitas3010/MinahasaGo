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
import 'dart:async' as _i2;
import 'package:minahasago_client/src/protocol/destination.dart' as _i3;
import 'package:minahasago_client/src/protocol/route_result.dart' as _i4;
import 'package:minahasago_client/src/protocol/tour_group.dart' as _i5;
import 'package:minahasago_client/src/protocol/leave_group_result.dart' as _i6;
import 'package:minahasago_client/src/protocol/my_active_group.dart' as _i7;
import 'package:minahasago_client/src/protocol/group_location_update.dart'
    as _i8;
import 'package:minahasago_client/src/protocol/greetings/greeting.dart' as _i9;
import 'protocol.dart' as _i10;

/// {@category Endpoint}
class EndpointAdminDestination extends _i1.EndpointRef {
  EndpointAdminDestination(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminDestination';

  _i2.Future<List<_i3.Destination>> list() =>
      caller.callServerEndpoint<List<_i3.Destination>>(
        'adminDestination',
        'list',
        {},
      );

  _i2.Future<_i3.Destination> create(_i3.Destination d) =>
      caller.callServerEndpoint<_i3.Destination>(
        'adminDestination',
        'create',
        {'d': d},
      );

  _i2.Future<_i3.Destination> update(_i3.Destination d) =>
      caller.callServerEndpoint<_i3.Destination>(
        'adminDestination',
        'update',
        {'d': d},
      );

  _i2.Future<void> delete(int id) => caller.callServerEndpoint<void>(
    'adminDestination',
    'delete',
    {'id': id},
  );

  _i2.Future<_i3.Destination> addDestination(_i3.Destination d) =>
      caller.callServerEndpoint<_i3.Destination>(
        'adminDestination',
        'addDestination',
        {'d': d},
      );

  _i2.Future<_i3.Destination> updateDestination(_i3.Destination d) =>
      caller.callServerEndpoint<_i3.Destination>(
        'adminDestination',
        'updateDestination',
        {'d': d},
      );

  _i2.Future<void> deleteDestination(int id) => caller.callServerEndpoint<void>(
    'adminDestination',
    'deleteDestination',
    {'id': id},
  );
}

/// {@category Endpoint}
class EndpointAuthPing extends _i1.EndpointRef {
  EndpointAuthPing(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'authPing';

  _i2.Future<bool> isSignedIn() => caller.callServerEndpoint<bool>(
    'authPing',
    'isSignedIn',
    {},
  );
}

/// {@category Endpoint}
class EndpointDestination extends _i1.EndpointRef {
  EndpointDestination(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'destination';

  _i2.Future<int> importDestinationsFromExcel(String filePath) =>
      caller.callServerEndpoint<int>(
        'destination',
        'importDestinationsFromExcel',
        {'filePath': filePath},
      );

  _i2.Future<int> buildKnnGraph({required int k}) =>
      caller.callServerEndpoint<int>(
        'destination',
        'buildKnnGraph',
        {'k': k},
      );

  _i2.Future<List<_i3.Destination>> getAllDestinations({
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_i3.Destination>>(
    'destination',
    'getAllDestinations',
    {
      'limit': limit,
      'offset': offset,
    },
  );

  _i2.Future<int> seedDestinationsDefault() => caller.callServerEndpoint<int>(
    'destination',
    'seedDestinationsDefault',
    {},
  );
}

/// {@category Endpoint}
class EndpointDev extends _i1.EndpointRef {
  EndpointDev(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dev';

  _i2.Future<int> importDestinations() => caller.callServerEndpoint<int>(
    'dev',
    'importDestinations',
    {},
  );
}

/// {@category Endpoint}
class EndpointFirebaseTest extends _i1.EndpointRef {
  EndpointFirebaseTest(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'firebaseTest';

  _i2.Future<String> verifyFirebaseToken(String firebaseToken) =>
      caller.callServerEndpoint<String>(
        'firebaseTest',
        'verifyFirebaseToken',
        {'firebaseToken': firebaseToken},
      );
}

/// {@category Endpoint}
class EndpointRole extends _i1.EndpointRef {
  EndpointRole(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'role';

  _i2.Future<void> ensureUserRole() => caller.callServerEndpoint<void>(
    'role',
    'ensureUserRole',
    {},
  );

  _i2.Future<bool> isAdmin() => caller.callServerEndpoint<bool>(
    'role',
    'isAdmin',
    {},
  );
}

/// {@category Endpoint}
class EndpointRouting extends _i1.EndpointRef {
  EndpointRouting(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'routing';

  /// Bellman-Ford shortest path pada graph DestinationEdge.
  /// NOTE: tetap pakai signature yang sudah ada: getRoute(session, startId, endId)
  _i2.Future<_i4.RouteResult> getRoute(
    int startId,
    int endId,
  ) => caller.callServerEndpoint<_i4.RouteResult>(
    'routing',
    'getRoute',
    {
      'startId': startId,
      'endId': endId,
    },
  );

  /// Helper: ambil detail destinasi untuk list id (pathIds -> lat/lon)
  _i2.Future<List<_i3.Destination>> getDestinationsByIds({
    required List<int> ids,
  }) => caller.callServerEndpoint<List<_i3.Destination>>(
    'routing',
    'getDestinationsByIds',
    {'ids': ids},
  );
}

/// {@category Endpoint}
class EndpointGroup extends _i1.EndpointRef {
  EndpointGroup(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'group';

  _i2.Future<_i5.TourGroup> createGroup({required String name}) =>
      caller.callServerEndpoint<_i5.TourGroup>(
        'group',
        'createGroup',
        {'name': name},
      );

  _i2.Future<_i5.TourGroup> joinGroup({required String joinCode}) =>
      caller.callServerEndpoint<_i5.TourGroup>(
        'group',
        'joinGroup',
        {'joinCode': joinCode},
      );

  _i2.Future<_i6.LeaveGroupResult> leaveGroup({required int groupId}) =>
      caller.callServerEndpoint<_i6.LeaveGroupResult>(
        'group',
        'leaveGroup',
        {'groupId': groupId},
      );

  _i2.Future<_i7.MyActiveGroup?> getMyActiveGroup() =>
      caller.callServerEndpoint<_i7.MyActiveGroup?>(
        'group',
        'getMyActiveGroup',
        {},
      );

  /// Client kirim lokasi dirinya (server akan broadcast ke member lain).
  _i2.Future<bool> updateMyLocation({
    required int groupId,
    required double lat,
    required double lng,
    double? heading,
    double? speed,
  }) => caller.callServerEndpoint<bool>(
    'group',
    'updateMyLocation',
    {
      'groupId': groupId,
      'lat': lat,
      'lng': lng,
      'heading': heading,
      'speed': speed,
    },
  );

  _i2.Stream<_i8.GroupLocationUpdate> subscribeLocations({
    required int groupId,
  }) =>
      caller.callStreamingServerEndpoint<
        _i2.Stream<_i8.GroupLocationUpdate>,
        _i8.GroupLocationUpdate
      >(
        'group',
        'subscribeLocations',
        {'groupId': groupId},
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _i1.EndpointRef {
  EndpointGreeting(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _i2.Future<_i9.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i9.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    @Deprecated(
      'Use authKeyProvider instead. This will be removed in future releases.',
    )
    super.authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
         host,
         _i10.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
       ) {
    adminDestination = EndpointAdminDestination(this);
    authPing = EndpointAuthPing(this);
    destination = EndpointDestination(this);
    dev = EndpointDev(this);
    firebaseTest = EndpointFirebaseTest(this);
    role = EndpointRole(this);
    routing = EndpointRouting(this);
    group = EndpointGroup(this);
    greeting = EndpointGreeting(this);
  }

  late final EndpointAdminDestination adminDestination;

  late final EndpointAuthPing authPing;

  late final EndpointDestination destination;

  late final EndpointDev dev;

  late final EndpointFirebaseTest firebaseTest;

  late final EndpointRole role;

  late final EndpointRouting routing;

  late final EndpointGroup group;

  late final EndpointGreeting greeting;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
    'adminDestination': adminDestination,
    'authPing': authPing,
    'destination': destination,
    'dev': dev,
    'firebaseTest': firebaseTest,
    'role': role,
    'routing': routing,
    'group': group,
    'greeting': greeting,
  };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {};
}

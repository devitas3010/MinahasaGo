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
import '../endpoints/admin_destination_endpoint.dart' as _i2;
import '../endpoints/auth_ping_endpoint.dart' as _i3;
import '../endpoints/destination_endpoint.dart' as _i4;
import '../endpoints/dev_endpoint.dart' as _i5;
import '../endpoints/firebase_test_endpoint.dart' as _i6;
import '../endpoints/role_endpoint.dart' as _i7;
import '../endpoints/routing_endpoint.dart' as _i8;
import '../features/group/endpoints/group_endpoint.dart' as _i9;
import '../greetings/greeting_endpoint.dart' as _i10;
import 'package:minahasago_server/src/generated/destination.dart' as _i11;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'adminDestination': _i2.AdminDestinationEndpoint()
        ..initialize(
          server,
          'adminDestination',
          null,
        ),
      'authPing': _i3.AuthPingEndpoint()
        ..initialize(
          server,
          'authPing',
          null,
        ),
      'destination': _i4.DestinationEndpoint()
        ..initialize(
          server,
          'destination',
          null,
        ),
      'dev': _i5.DevEndpoint()
        ..initialize(
          server,
          'dev',
          null,
        ),
      'firebaseTest': _i6.FirebaseTestEndpoint()
        ..initialize(
          server,
          'firebaseTest',
          null,
        ),
      'role': _i7.RoleEndpoint()
        ..initialize(
          server,
          'role',
          null,
        ),
      'routing': _i8.RoutingEndpoint()
        ..initialize(
          server,
          'routing',
          null,
        ),
      'group': _i9.GroupEndpoint()
        ..initialize(
          server,
          'group',
          null,
        ),
      'greeting': _i10.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['adminDestination'] = _i1.EndpointConnector(
      name: 'adminDestination',
      endpoint: endpoints['adminDestination']!,
      methodConnectors: {
        'list': _i1.MethodConnector(
          name: 'list',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminDestination']
                          as _i2.AdminDestinationEndpoint)
                      .list(session),
        ),
        'create': _i1.MethodConnector(
          name: 'create',
          params: {
            'd': _i1.ParameterDescription(
              name: 'd',
              type: _i1.getType<_i11.Destination>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminDestination']
                          as _i2.AdminDestinationEndpoint)
                      .create(
                        session,
                        params['d'],
                      ),
        ),
        'update': _i1.MethodConnector(
          name: 'update',
          params: {
            'd': _i1.ParameterDescription(
              name: 'd',
              type: _i1.getType<_i11.Destination>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminDestination']
                          as _i2.AdminDestinationEndpoint)
                      .update(
                        session,
                        params['d'],
                      ),
        ),
        'delete': _i1.MethodConnector(
          name: 'delete',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminDestination']
                          as _i2.AdminDestinationEndpoint)
                      .delete(
                        session,
                        params['id'],
                      ),
        ),
        'addDestination': _i1.MethodConnector(
          name: 'addDestination',
          params: {
            'd': _i1.ParameterDescription(
              name: 'd',
              type: _i1.getType<_i11.Destination>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminDestination']
                          as _i2.AdminDestinationEndpoint)
                      .addDestination(
                        session,
                        params['d'],
                      ),
        ),
        'updateDestination': _i1.MethodConnector(
          name: 'updateDestination',
          params: {
            'd': _i1.ParameterDescription(
              name: 'd',
              type: _i1.getType<_i11.Destination>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminDestination']
                          as _i2.AdminDestinationEndpoint)
                      .updateDestination(
                        session,
                        params['d'],
                      ),
        ),
        'deleteDestination': _i1.MethodConnector(
          name: 'deleteDestination',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminDestination']
                          as _i2.AdminDestinationEndpoint)
                      .deleteDestination(
                        session,
                        params['id'],
                      ),
        ),
      },
    );
    connectors['authPing'] = _i1.EndpointConnector(
      name: 'authPing',
      endpoint: endpoints['authPing']!,
      methodConnectors: {
        'isSignedIn': _i1.MethodConnector(
          name: 'isSignedIn',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authPing'] as _i3.AuthPingEndpoint)
                  .isSignedIn(session),
        ),
      },
    );
    connectors['destination'] = _i1.EndpointConnector(
      name: 'destination',
      endpoint: endpoints['destination']!,
      methodConnectors: {
        'importDestinationsFromExcel': _i1.MethodConnector(
          name: 'importDestinationsFromExcel',
          params: {
            'filePath': _i1.ParameterDescription(
              name: 'filePath',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['destination'] as _i4.DestinationEndpoint)
                  .importDestinationsFromExcel(
                    session,
                    params['filePath'],
                  ),
        ),
        'buildKnnGraph': _i1.MethodConnector(
          name: 'buildKnnGraph',
          params: {
            'k': _i1.ParameterDescription(
              name: 'k',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['destination'] as _i4.DestinationEndpoint)
                  .buildKnnGraph(
                    session,
                    k: params['k'],
                  ),
        ),
        'getAllDestinations': _i1.MethodConnector(
          name: 'getAllDestinations',
          params: {
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['destination'] as _i4.DestinationEndpoint)
                  .getAllDestinations(
                    session,
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'seedDestinationsDefault': _i1.MethodConnector(
          name: 'seedDestinationsDefault',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['destination'] as _i4.DestinationEndpoint)
                  .seedDestinationsDefault(session),
        ),
      },
    );
    connectors['dev'] = _i1.EndpointConnector(
      name: 'dev',
      endpoint: endpoints['dev']!,
      methodConnectors: {
        'importDestinations': _i1.MethodConnector(
          name: 'importDestinations',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dev'] as _i5.DevEndpoint)
                  .importDestinations(session),
        ),
      },
    );
    connectors['firebaseTest'] = _i1.EndpointConnector(
      name: 'firebaseTest',
      endpoint: endpoints['firebaseTest']!,
      methodConnectors: {
        'verifyFirebaseToken': _i1.MethodConnector(
          name: 'verifyFirebaseToken',
          params: {
            'firebaseToken': _i1.ParameterDescription(
              name: 'firebaseToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['firebaseTest'] as _i6.FirebaseTestEndpoint)
                  .verifyFirebaseToken(
                    session,
                    params['firebaseToken'],
                  ),
        ),
      },
    );
    connectors['role'] = _i1.EndpointConnector(
      name: 'role',
      endpoint: endpoints['role']!,
      methodConnectors: {
        'ensureUserRole': _i1.MethodConnector(
          name: 'ensureUserRole',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['role'] as _i7.RoleEndpoint).ensureUserRole(
                session,
              ),
        ),
        'isAdmin': _i1.MethodConnector(
          name: 'isAdmin',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['role'] as _i7.RoleEndpoint).isAdmin(session),
        ),
      },
    );
    connectors['routing'] = _i1.EndpointConnector(
      name: 'routing',
      endpoint: endpoints['routing']!,
      methodConnectors: {
        'getRoute': _i1.MethodConnector(
          name: 'getRoute',
          params: {
            'startId': _i1.ParameterDescription(
              name: 'startId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'endId': _i1.ParameterDescription(
              name: 'endId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['routing'] as _i8.RoutingEndpoint).getRoute(
                session,
                params['startId'],
                params['endId'],
              ),
        ),
        'getDestinationsByIds': _i1.MethodConnector(
          name: 'getDestinationsByIds',
          params: {
            'ids': _i1.ParameterDescription(
              name: 'ids',
              type: _i1.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['routing'] as _i8.RoutingEndpoint)
                  .getDestinationsByIds(
                    session,
                    ids: params['ids'],
                  ),
        ),
      },
    );
    connectors['group'] = _i1.EndpointConnector(
      name: 'group',
      endpoint: endpoints['group']!,
      methodConnectors: {
        'createGroup': _i1.MethodConnector(
          name: 'createGroup',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _i9.GroupEndpoint).createGroup(
                session,
                name: params['name'],
              ),
        ),
        'joinGroup': _i1.MethodConnector(
          name: 'joinGroup',
          params: {
            'joinCode': _i1.ParameterDescription(
              name: 'joinCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _i9.GroupEndpoint).joinGroup(
                session,
                joinCode: params['joinCode'],
              ),
        ),
        'leaveGroup': _i1.MethodConnector(
          name: 'leaveGroup',
          params: {
            'groupId': _i1.ParameterDescription(
              name: 'groupId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _i9.GroupEndpoint).leaveGroup(
                session,
                groupId: params['groupId'],
              ),
        ),
        'getMyActiveGroup': _i1.MethodConnector(
          name: 'getMyActiveGroup',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _i9.GroupEndpoint)
                  .getMyActiveGroup(session),
        ),
        'updateMyLocation': _i1.MethodConnector(
          name: 'updateMyLocation',
          params: {
            'groupId': _i1.ParameterDescription(
              name: 'groupId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'lat': _i1.ParameterDescription(
              name: 'lat',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'lng': _i1.ParameterDescription(
              name: 'lng',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'heading': _i1.ParameterDescription(
              name: 'heading',
              type: _i1.getType<double?>(),
              nullable: true,
            ),
            'speed': _i1.ParameterDescription(
              name: 'speed',
              type: _i1.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['group'] as _i9.GroupEndpoint).updateMyLocation(
                    session,
                    groupId: params['groupId'],
                    lat: params['lat'],
                    lng: params['lng'],
                    heading: params['heading'],
                    speed: params['speed'],
                  ),
        ),
        'subscribeLocations': _i1.MethodStreamConnector(
          name: 'subscribeLocations',
          params: {
            'groupId': _i1.ParameterDescription(
              name: 'groupId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _i1.MethodStreamReturnType.streamType,
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['group'] as _i9.GroupEndpoint).subscribeLocations(
                session,
                groupId: params['groupId'],
              ),
        ),
      },
    );
    connectors['greeting'] = _i1.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['greeting'] as _i10.GreetingEndpoint).hello(
                session,
                params['name'],
              ),
        ),
      },
    );
  }
}

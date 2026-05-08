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
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i4;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i5;
import 'package:minahasago_client/src/protocol/route_result.dart' as _i6;
import 'package:minahasago_client/src/protocol/tour_group.dart' as _i7;
import 'package:minahasago_client/src/protocol/leave_group_result.dart' as _i8;
import 'package:minahasago_client/src/protocol/my_active_group.dart' as _i9;
import 'package:minahasago_client/src/protocol/group_location_update.dart'
    as _i10;
import 'package:minahasago_client/src/protocol/greetings/greeting.dart' as _i11;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i12;
import 'protocol.dart' as _i13;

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

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _i4.EndpointEmailIdpBase {
  EndpointEmailIdp(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i2.Future<_i5.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_i5.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _i2.Future<_i1.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_i1.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _i2.Future<String> verifyRegistrationCode({
    required _i1.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _i2.Future<_i5.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_i5.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _i2.Future<_i1.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_i1.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _i2.Future<String> verifyPasswordResetCode({
    required _i1.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i2.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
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
  _i2.Future<_i6.RouteResult> getRoute(
    int startId,
    int endId,
  ) => caller.callServerEndpoint<_i6.RouteResult>(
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

  _i2.Future<_i7.TourGroup> createGroup({required String name}) =>
      caller.callServerEndpoint<_i7.TourGroup>(
        'group',
        'createGroup',
        {'name': name},
      );

  _i2.Future<_i7.TourGroup> joinGroup({required String joinCode}) =>
      caller.callServerEndpoint<_i7.TourGroup>(
        'group',
        'joinGroup',
        {'joinCode': joinCode},
      );

  _i2.Future<_i8.LeaveGroupResult> leaveGroup({required int groupId}) =>
      caller.callServerEndpoint<_i8.LeaveGroupResult>(
        'group',
        'leaveGroup',
        {'groupId': groupId},
      );

  _i2.Future<_i9.MyActiveGroup?> getMyActiveGroup() =>
      caller.callServerEndpoint<_i9.MyActiveGroup?>(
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

  _i2.Stream<_i10.GroupLocationUpdate> subscribeLocations({
    required int groupId,
  }) =>
      caller.callStreamingServerEndpoint<
        _i2.Stream<_i10.GroupLocationUpdate>,
        _i10.GroupLocationUpdate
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
  _i2.Future<_i11.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i11.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) {
    auth = _i12.Caller(client);
    serverpod_auth_idp = _i4.Caller(client);
    serverpod_auth_core = _i5.Caller(client);
  }

  late final _i12.Caller auth;

  late final _i4.Caller serverpod_auth_idp;

  late final _i5.Caller serverpod_auth_core;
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
         _i13.Protocol(),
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
    emailIdp = EndpointEmailIdp(this);
    role = EndpointRole(this);
    routing = EndpointRouting(this);
    group = EndpointGroup(this);
    greeting = EndpointGreeting(this);
    modules = Modules(this);
  }

  late final EndpointAdminDestination adminDestination;

  late final EndpointAuthPing authPing;

  late final EndpointDestination destination;

  late final EndpointDev dev;

  late final EndpointEmailIdp emailIdp;

  late final EndpointRole role;

  late final EndpointRouting routing;

  late final EndpointGroup group;

  late final EndpointGreeting greeting;

  late final Modules modules;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
    'adminDestination': adminDestination,
    'authPing': authPing,
    'destination': destination,
    'dev': dev,
    'emailIdp': emailIdp,
    'role': role,
    'routing': routing,
    'group': group,
    'greeting': greeting,
  };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {
    'auth': modules.auth,
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}

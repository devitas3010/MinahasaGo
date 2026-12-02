import 'package:minahasago_client/minahasago_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'firebase_auth_provider.dart';

class AppClient {
  static late Client client;

  static final FirebaseAuthProvider authProvider = FirebaseAuthProvider();

  static Future<void> init(String host) async {
    final normalizedHost =
        host.endsWith('/') ? host.substring(0, host.length - 1) : host;

    client = Client(
      normalizedHost,
    );

    client.authKeyProvider = FirebaseAuthProvider();

    client.connectivityMonitor = FlutterConnectivityMonitor();
  }
}

import 'package:minahasago_client/minahasago_client.dart';
import 'package:serverpod_auth_shared_flutter/serverpod_auth_shared_flutter.dart';

class AppClient {
  static late Client client;
  static late SessionManager sessionManager;

  static Future<void> init(String host) async {
    final normalizedHost = host.endsWith('/')
        ? host.substring(0, host.length - 1)
        : host;

    client = Client(
      normalizedHost,
      // ignore: deprecated_member_use
      authenticationKeyManager: FlutterAuthenticationKeyManager(),
    );

    sessionManager = SessionManager(caller: client.modules.auth);

    // ✅ WAJIB: ini yang load authKey dari storage dan bikin auto-login bekerja
    await sessionManager.initialize();
  }
}

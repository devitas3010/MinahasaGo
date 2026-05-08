import 'dart:io';
import 'package:serverpod/serverpod.dart';

import 'src/generated/protocol.dart';
import 'src/generated/endpoints.dart';

// Auth module
import 'package:serverpod_auth_server/serverpod_auth_server.dart' as auth;

Future<void> run(List<String> args) async {
  final pod = Serverpod(
    args,
    Protocol(),
    Endpoints(),
    authenticationHandler: auth.authenticationHandler,
  );

  // OTP ke terminal (SIGNUP + RESET) - WAJIB return bool
  auth.AuthConfig.set(
    auth.AuthConfig(
      sendValidationEmail: (session, email, validationCode) async {
        final msg = 'OTP SIGNUP for $email = $validationCode';
        session.log(msg, level: LogLevel.info);
        stdout.writeln(msg);
        return true; // <--- PENTING!
      },
      sendPasswordResetEmail: (session, userInfo, resetCode) async {
        final email = userInfo.email ?? '(no-email)';
        final msg = 'OTP RESET for $email = $resetCode';
        session.log(msg, level: LogLevel.info);
        stdout.writeln(msg);
        return true; // <--- PENTING!
      },
    ),
  );

  await pod.start();
}

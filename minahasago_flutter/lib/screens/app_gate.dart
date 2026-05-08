import 'package:flutter/material.dart';

import '../src/core/app_client.dart';
import '../src/features/auth/presentation/sign_in_screen.dart';
import '../src/features/map/presentation/map_screen.dart';

class AppGate extends StatefulWidget {
  const AppGate({super.key});

  @override
  State<AppGate> createState() => _AppGateState();
}

class _AppGateState extends State<AppGate> {
  late final Future<void> _initSession;

  @override
  void initState() {
    super.initState();
    _initSession = AppClient.sessionManager.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _initSession,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }
        if (snap.hasError) {
          return Scaffold(
            body: Center(child: Text('Session init gagal: ${snap.error}')),
          );
        }

        return AnimatedBuilder(
          animation: AppClient.sessionManager,
          builder: (context, _) {
            if (AppClient.sessionManager.isSignedIn) {
              return const MapScreen();
            }
            return SignInScreen(
              onSignedIn: () async {
                await AppClient.sessionManager.refreshSession();
              },
            );
          },
        );
      },
    );
  }
}

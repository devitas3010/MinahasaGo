import 'package:flutter/material.dart';
import '../../../core/app_client.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthDebugScreen extends StatefulWidget {
  const AuthDebugScreen({super.key});

  @override
  State<AuthDebugScreen> createState() => _AuthDebugScreenState();
}

class _AuthDebugScreenState extends State<AuthDebugScreen> {
  String _status = 'Idle';
  Future<void> _checkSession() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      setState(() {
        _status = '''
NOT LOGGED IN ❌
''';
      });
      return;
    }
    setState(() {
      _status = '''
LOGGED IN ✅

UUID  : ${user.uid}
Email : ${user.email}
Name  : ${user.displayName ?? '_'}
Verified : $user.emailVerified}
''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Firebase Auth Debug')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: _checkSession,
              child: const Text('Check Session'),
            ),
            const SizedBox(height: 12),
            Text(_status),
          ],
        ),
      ),
    );
  }
}

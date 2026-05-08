import 'package:flutter/material.dart';
import '../../../core/app_client.dart';

class AuthDebugScreen extends StatefulWidget {
  const AuthDebugScreen({super.key});

  @override
  State<AuthDebugScreen> createState() => _AuthDebugScreenState();
}

class _AuthDebugScreenState extends State<AuthDebugScreen> {
  String _status = 'Idle';

  Future<void> _checkSession() async {
    setState(() => _status = 'Checking session...');

    try {
      // Endpoint requireLogin tapi aman (read-only)
      final g = await AppClient.client.group.getMyActiveGroup();

      setState(() {
        _status =
            '''
LOGGED IN ✅
activeGroup: ${g?.groupId ?? '-'}
joinCode   : ${g?.joinCode ?? '-'}
name       : ${g?.name ?? '-'}
''';
      });
    } catch (e) {
      setState(() {
        _status =
            '''
NOT LOGGED IN ❌
$e
''';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Auth Debug')),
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

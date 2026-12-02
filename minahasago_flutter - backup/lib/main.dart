import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/app_gate.dart';
import 'src/core/app_client.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Object? initError;
  StackTrace? initStack;

  try {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);

    final apiUrl = await _loadApiUrl();

    debugPrint('SERVER URL = $apiUrl');

    await AppClient.init(apiUrl);
  } catch (e, st) {
    initError = e;
    initStack = st;
  }

  runApp(
    MyApp(
      initError: initError,
      initStack: initStack,
    ),
  );
}

Future<String> _loadApiUrl() async {
  // Membaca URL dari --dart-define=API_URL=...
  const definedApiUrl = String.fromEnvironment('API_URL');

  if (definedApiUrl.trim().isNotEmpty) {
    return definedApiUrl.trim();
  }

  // Jika tidak ada dart-define, coba baca assets/config.json
  try {
    final rawConfig = await rootBundle.loadString('assets/config.json');
    final config = jsonDecode(rawConfig) as Map<String, dynamic>;

    final configuredApiUrl = config['apiUrl'] as String?;

    if (configuredApiUrl != null && configuredApiUrl.trim().isNotEmpty) {
      return configuredApiUrl.trim();
    }
  } catch (_) {
    // Abaikan jika file config tidak ada
  }

  // Default API production
  return 'https://api.minahasago.id';
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.initError,
    required this.initStack,
  });

  final Object? initError;
  final StackTrace? initStack;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: initError == null
          ? const AppGate()
          : _InitErrorScreen(
              error: initError!,
              stack: initStack,
            ),
    );
  }
}

class _InitErrorScreen extends StatelessWidget {
  const _InitErrorScreen({
    required this.error,
    this.stack,
  });

  final Object error;
  final StackTrace? stack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Initialization Error'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: SelectableText(
            'Gagal inisialisasi client\n\n'
            '$error\n\n'
            '${stack ?? ''}',
          ),
        ),
      ),
    );
  }
}

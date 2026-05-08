import 'package:flutter/material.dart';
import 'screens/app_gate.dart';
import 'src/core/app_client.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Object? initError;
  StackTrace? initStack;

  try {
    await AppClient.init('http://10.0.2.2:8080/');
  } catch (e, st) {
    initError = e;
    initStack = st;
  }

  runApp(MyApp(initError: initError, initStack: initStack));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.initError, required this.initStack});

  final Object? initError;
  final StackTrace? initStack;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: initError == null
          ? const AppGate()
          : _InitErrorScreen(error: initError!, stack: initStack),
    );
  }
}

class _InitErrorScreen extends StatelessWidget {
  const _InitErrorScreen({required this.error, this.stack});

  final Object error;
  final StackTrace? stack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Text(
              'Gagal inisialisasi client:\n\n$error\n\n${stack ?? ""}',
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ),
      ),
    );
  }
}

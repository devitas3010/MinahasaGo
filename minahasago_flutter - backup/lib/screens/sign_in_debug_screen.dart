import 'package:flutter/material.dart';
import '../src/features/auth/presentation/sign_in_screen.dart';

class SignInDebugScreen extends StatelessWidget {
  const SignInDebugScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SignInScreen(
      onSignedIn: () => Navigator.of(context).maybePop(),
    );
  }
}

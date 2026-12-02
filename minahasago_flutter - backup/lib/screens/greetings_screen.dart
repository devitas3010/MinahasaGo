import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class GreetingsScreen extends StatefulWidget {
  final Future<void> Function()? onSignOut;
  const GreetingsScreen({super.key, this.onSignOut});

  @override
  State<GreetingsScreen> createState() => _GreetingsScreenState();
}

class _GreetingsScreenState extends State<GreetingsScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? _resultMessage;
  String? _errorMessage;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _codeController = TextEditingController();

  bool _waitingVerification = false;

  Future<void> callSignup() async {
    try {
      final ok = await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      await _auth.currentUser!.sendEmailVerification();

      setState(() {
        _errorMessage = null;
        _resultMessage =
            'Akun berhasil dibuat. Silahkan cek email untuk verifikasi';
        _waitingVerification = true;
      });
    } on FirebaseAuthException catch (e) {
      setState(() {
        _errorMessage = e.message;
        _resultMessage = null;
      });
    }
  }

  Future<void> verifyAccount() async {
    try {
      await _auth.currentUser?.reload();
      final user = _auth.currentUser;
      if (user != null && user.emailVerified) {
        setState(() {
          _resultMessage = 'Email berhasil diverifikasi';
          _errorMessage = null;
        });
      } else {
        setState(() {
          _errorMessage = 'Email belum diverifikasi';
          _resultMessage = null;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _resultMessage = null;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          if (widget.onSignOut != null) ...[
            const Text('You are connected'),
            ElevatedButton(
              onPressed: widget.onSignOut,
              child: const Text('Sign out'),
            ),
          ],
          const SizedBox(height: 32),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(hintText: 'Name'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _emailController,
            decoration: const InputDecoration(hintText: 'Email'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _passwordController,
            obscureText: true,
            decoration: const InputDecoration(hintText: 'Password'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: callSignup,
            child: const Text('Sign up'),
          ),
          if (_waitingVerification) ...[
            const SizedBox(height: 16),
            Text(
              'silahkan buka Gmail lalu klik link verifikasi',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: verifyAccount,
              child: const Text('Saya sudah verifikasi'),
            ),
          ],
          const SizedBox(height: 16),
          _ResultDisplay(
            resultMessage: _resultMessage,
            errorMessage: _errorMessage,
          ),
        ],
      ),
    );
  }
}

class _ResultDisplay extends StatelessWidget {
  final String? resultMessage;
  final String? errorMessage;

  const _ResultDisplay({this.resultMessage, this.errorMessage});

  @override
  Widget build(BuildContext context) {
    String text;
    Color backgroundColor;

    if (errorMessage != null) {
      backgroundColor = Colors.red[300]!;
      text = errorMessage!;
    } else if (resultMessage != null) {
      backgroundColor = Colors.green[300]!;
      text = resultMessage!;
    } else {
      backgroundColor = Colors.grey[300]!;
      text = 'No server response yet.';
    }

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 50),
      child: Container(
        color: backgroundColor,
        child: Center(child: Text(text)),
      ),
    );
  }
}

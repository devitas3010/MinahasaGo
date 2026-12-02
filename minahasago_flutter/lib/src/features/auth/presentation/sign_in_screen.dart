import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:minahasago_flutter/src/core/app_client.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({
    super.key,
    required this.onSignedIn,
  });

  final Future<void> Function() onSignedIn;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

enum _AuthMode { signIn, signUp }

class _SignInScreenState extends State<SignInScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  _AuthMode _mode = _AuthMode.signIn;

  bool _busy = false;
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  Future<void> _doSignIn() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _busy = true);

    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text.trim(),
      );

      final user = credential.user;

      if (user == null) {
        _toast('Sign in failed.');
        return;
      }

      await user.reload();

      if (!user.emailVerified) {
        _toast('Email not verified. Please verify your email.');
        await user.sendEmailVerification();
        return;
      }

      // Pastikan Firebase mempunyai ID Token terbaru.
      final token = await user.getIdToken(true);

      if (token == null) {
        _toast('Firebase ID Token tidak tersedia.');
        return;
      }

      // ==========================================
      // PANGGIL SERVERPOD DI SINI
      // ==========================================
      final result =
          await AppClient.client.firebaseTest.verifyFirebaseToken(token);

      print('HASIL SERVERPOD: $result');

      // Kalau Firebase + Serverpod berhasil
      await widget.onSignedIn();
    } on FirebaseAuthException catch (e) {
      _toast(e.message ?? 'Sign in error');
    } catch (e) {
      _toast('Server authentication error: $e');
      print('SERVERPOD ERROR: $e');
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _doSignUp() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
          email: _emailCtrl.text.trim(), password: _passwordCtrl.text.trim());
      await credential.user!.updateDisplayName(_nameCtrl.text.trim());
      await credential.user!.sendEmailVerification();
      await _auth.signOut();
      _toast('Sign up successful. Please verify your email before signing in.');
      setState(
        () {
          _mode = _AuthMode.signIn;
        },
      );
    } on FirebaseAuthException catch (e) {
      _toast(e.message ?? 'Sign up error');
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  void _switchMode(_AuthMode mode) {
    if (_busy) return;
    setState(() {
      _mode = mode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isSignIn = _mode == _AuthMode.signIn;
    final isSignUp = _mode == _AuthMode.signUp;

    return Scaffold(
      backgroundColor: const Color(0xFFF3ECFF),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  const _Header(),
                  const SizedBox(height: 18),

                  // Card form
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 28,
                          offset: Offset(0, 12),
                          color: Color(0x22000000),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(18),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            isSignIn
                                ? 'sign in with email'
                                : 'sign up with email',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 14),
                          if (isSignUp) ...[
                            TextFormField(
                              controller: _nameCtrl,
                              enabled: !_busy, // ⬅️ DI SINI
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'Name',
                                prefixIcon: Icon(Icons.badge_outlined),
                                border: OutlineInputBorder(),
                              ),
                              validator: (v) {
                                final s = (v ?? '').trim();
                                if (s.isEmpty) return 'Nama wajib diisi';
                                if (s.length < 3) return 'Minimal 3 karakter';
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),
                          ],
                          TextFormField(
                            controller: _emailCtrl,
                            enabled: !_busy,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: !_busy
                                ? TextInputAction.next
                                : TextInputAction.next,
                            decoration: const InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.email_outlined),
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) {
                              if ((v ?? '').trim().isEmpty) {
                                return 'Email wajib diisi';
                              }
                              if (!v!.contains('@')) {
                                return 'Email tidak valid';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _passwordCtrl,
                            obscureText: _obscure,
                            textInputAction: TextInputAction.done,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: const Icon(Icons.lock_outline),
                              border: const OutlineInputBorder(),
                              suffixIcon: IconButton(
                                onPressed: _busy
                                    ? null
                                    : () =>
                                        setState(() => _obscure = !_obscure),
                                icon: Icon(
                                  _obscure
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                              ),
                            ),
                            validator: (v) {
                              if ((v ?? '').isEmpty) {
                                return 'Password wajib diisi';
                              }
                              if (v!.length < 8) {
                                return 'Pasword minimal 8 karakter';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 8),
                          FilledButton(
                            onPressed: _busy
                                ? null
                                : () async {
                                    // Jangan return Future ke callback yang bertipe void.
                                    if (isSignUp) {
                                      await _doSignUp();
                                    } else {
                                      await _doSignIn();
                                    }
                                  },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: _busy
                                  ? const SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2),
                                    )
                                  : Text(
                                      isSignIn ? 'Sign In' : 'Sign Up',
                                    ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextButton(
                            onPressed: _busy
                                ? null
                                : () => _switchMode(
                                      isSignIn
                                          ? _AuthMode.signUp
                                          : _AuthMode.signIn,
                                    ),
                            child: Text(
                              isSignIn
                                  ? "Don't have an account? Sign up"
                                  : "Already have an account? Sign in",
                            ),
                          ),
                          TextButton(
                            onPressed: _busy
                                ? null
                                : () => _switchMode(_AuthMode.signIn),
                            child: const Text('Back to sign in'),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),
                  const Text(
                    'Dengan masuk, kamu menyetujui kebijakan penggunaan aplikasi.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: Color(0xFF5B3CC4),
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Icon(Icons.map_outlined, size: 44, color: Colors.white),
          ),
        ),
        SizedBox(height: 12),
        Text(
          'MinahasaGo',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
        ),
        SizedBox(height: 6),
        Text(
          'Masuk untuk mulai touring & realtime group.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black54),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:serverpod_auth_email_flutter/serverpod_auth_email_flutter.dart';
import 'package:minahasago_flutter/src/core/app_client.dart';

/// SignIn / SignUp screen untuk MinahasaGo (Email auth via Serverpod).
///
/// Catatan:
/// - Pakai EmailAuthController (serverpod_auth_email_flutter)
/// - Setelah sukses sign in / validate account -> panggil onSignedIn()
class SignInScreen extends StatefulWidget {
  const SignInScreen({
    super.key,
    required this.onSignedIn,
  });

  final VoidCallback onSignedIn;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

enum _AuthMode { signIn, signUp, verify }

class _SignInScreenState extends State<SignInScreen> {
  late final EmailAuthController _auth;

  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();

  String? _pendingEmail;
  String? _pendingPassword;

  final _formKey = GlobalKey<FormState>();

  _AuthMode _mode = _AuthMode.signIn;
  bool _busy = false;
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _auth = EmailAuthController(AppClient.client.modules.auth as dynamic);
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _nameCtrl.dispose();
    _codeCtrl.dispose();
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
      final email = _emailCtrl.text.trim().toLowerCase();
      final user = await _auth.signIn(
        email,
        _passwordCtrl.text,
      );

      if (!mounted) return;

      if (user == null) {
        _toast('Login gagal. Periksa email/password.');
        return;
      }

      widget.onSignedIn();
    } catch (e) {
      _toast('Login error: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _doSignUp() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _busy = true);
    try {
      _pendingEmail = _emailCtrl.text.trim(); // ✅ tambah
      _pendingPassword = _passwordCtrl.text; // ✅ tambah

      final ok = await _auth.createAccountRequest(
        _nameCtrl.text.trim(),
        _pendingEmail!, // ✅ pakai
        _pendingPassword!, // ✅ pakai
      );

      if (!mounted) return;

      if (!ok) {
        _toast('Gagal membuat akun. Coba email lain / cek koneksi.');
        return;
      }

      setState(() => _mode = _AuthMode.verify);
      _toast('Kode verifikasi sudah dikirim. Cek MailHog.');
    } catch (e) {
      _toast('Sign up error: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _doVerify() async {
    final code = _codeCtrl.text.trim();
    if (code.isEmpty) {
      _toast('Masukkan verification code.');
      return;
    }

    setState(() => _busy = true);
    try {
      final email = _emailCtrl.text.trim().toLowerCase();
      final password = _passwordCtrl.text;

      // 1) Coba validate OTP
      final validatedUser = await _auth.validateAccount(email, code);

      if (!mounted) return;

      // 2) Setelah validate (baik sukses atau null), coba signIn untuk memastikan session terbentuk
      final signedInUser = await _auth.signIn(email, password);

      if (!mounted) return;

      if (signedInUser != null) {
        widget.onSignedIn();
        return;
      }

      // 3) Jika signIn gagal, barulah tampilkan error OTP
      if (validatedUser == null) {
        _toast('Kode salah / expired. Coba lagi.');
        return;
      }

      _toast('Akun terverifikasi, tapi login gagal. Coba Sign In.');
      setState(() => _mode = _AuthMode.signIn);
    } catch (e) {
      _toast('Verify error: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _switchMode(_AuthMode m) {
    if (_busy) return;
    setState(() {
      _mode = m;
      _codeCtrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isSignIn = _mode == _AuthMode.signIn;
    final isSignUp = _mode == _AuthMode.signUp;
    final isVerify = _mode == _AuthMode.verify;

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
                            isVerify
                                ? 'Verify account'
                                : (isSignIn
                                    ? 'Sign in with email'
                                    : 'Sign up with email'),
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 14),
                          if (isSignUp) ...[
                            TextFormField(
                              controller: _nameCtrl,
                              enabled: !isVerify && !_busy, // ⬅️ DI SINI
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
                            enabled: !isVerify && !_busy,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: isVerify
                                ? TextInputAction.next
                                : TextInputAction.next,
                            decoration: const InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.email_outlined),
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) {
                              final s = (v ?? '').trim();
                              if (s.isEmpty) return 'Email wajib diisi';
                              if (!s.contains('@')) return 'Email tidak valid';
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),
                          if (!isVerify) ...[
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
                                final s = (v ?? '');
                                if (s.isEmpty) return 'Password wajib diisi';
                                if (s.length < 8) return 'Minimal 8 karakter';
                                return null;
                              },
                            ),
                            const SizedBox(height: 10),
                          ],
                          if (isVerify) ...[
                            TextFormField(
                              controller: _codeCtrl,
                              keyboardType: TextInputType.text,
                              textCapitalization: TextCapitalization.none,
                              autocorrect: false,
                              enableSuggestions: false,
                              textInputAction: TextInputAction.done,
                              decoration: const InputDecoration(
                                labelText: 'Verification code',
                                prefixIcon: Icon(Icons.verified_outlined),
                                border: OutlineInputBorder(),
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                          const SizedBox(height: 8),
                          FilledButton(
                            onPressed: _busy
                                ? null
                                : () {
                                    // Jangan return Future ke callback yang bertipe void.
                                    if (isSignIn) {
                                      _doSignIn();
                                      return;
                                    }
                                    if (isSignUp) {
                                      _doSignUp();
                                      return;
                                    }
                                    _doVerify();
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
                                      isVerify
                                          ? 'Verify'
                                          : (isSignIn ? 'Sign in' : 'Sign up'),
                                    ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (!isVerify)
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
                          if (isVerify)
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

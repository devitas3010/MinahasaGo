import 'dart:convert';

// import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:jose/jose.dart';

class FirebaseUser {
  final String uid;
  final String email;
  final String? name;

  FirebaseUser({
    required this.uid,
    required this.email,
    this.name,
  });
}

class FirebaseVerifier {
  static const String projectId = 'minahasago-99f81';

  static const String issuer = 'https://securetoken.google.com/$projectId';

  static const String publicKeysUrl =
      'https://www.googleapis.com/robot/v1/metadata/x509/securetoken@system.gserviceaccount.com';

  static Map<String, dynamic>? _cachedKeys;
  static DateTime? _cacheExpiry;

  /// Verifikasi Firebase ID Token dan mengambil informasi user.
  static Future<FirebaseUser> verifyToken(String token) async {
    if (token.isEmpty) {
      throw Exception('Firebase token kosong.');
    }

    try {
      final parts = token.split('.');

      if (parts.length != 3) {
        throw Exception('Firebase token bukan JWT yang valid.');
      }

      final header = _decodeJwtPart(parts[0]);
      final payload = _decodeJwtPart(parts[1]);

      final kid = header['kid'];

      if (kid == null || kid is! String) {
        throw Exception('JWT tidak memiliki kid.');
      }

      final alg = header['alg'];

      if (alg != 'RS256') {
        throw Exception('Algoritma JWT tidak valid: $alg');
      }

      final keys = await _getPublicKeys();

      final certificate = keys[kid];

      if (certificate == null || certificate is! String) {
        throw Exception('Firebase public key tidak ditemukan.');
      }

      final key = JsonWebKey.fromPem(
        certificate,
        keyId: kid,
      );

      final jws = JsonWebSignature.fromCompactSerialization(
        token,
      );

      final keyStore = JsonWebKeyStore()..addKey(key);

      final verified = await jws.verify(
        keyStore,
      );

      if (!verified) {
        throw Exception('Firebase token signature tidak valid.');
      }

      _validatePayload(payload);

      final uid = payload['user_id'] ?? payload['sub'];
      final email = payload['email'];

      if (uid == null || uid is! String || uid.isEmpty) {
        throw Exception('Firebase UID tidak ditemukan.');
      }

      return FirebaseUser(
        uid: uid,
        email: email is String ? email : '',
        name: payload['name'] is String ? payload['name'] : null,
      );
    } catch (e) {
      throw Exception('Firebase token verification gagal: $e');
    }
  }

  static Future<Map<String, dynamic>> _getPublicKeys() async {
    final now = DateTime.now();

    if (_cachedKeys != null &&
        _cacheExpiry != null &&
        now.isBefore(_cacheExpiry!)) {
      return _cachedKeys!;
    }

    final response = await http.get(
      Uri.parse(publicKeysUrl),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Gagal mengambil Firebase public keys. '
        'HTTP ${response.statusCode}',
      );
    }

    final keys = jsonDecode(response.body);

    if (keys is! Map<String, dynamic>) {
      throw Exception('Format Firebase public keys tidak valid.');
    }

    _cachedKeys = keys;

    final cacheControl = response.headers['cache-control'];

    var maxAge = const Duration(hours: 1);

    if (cacheControl != null) {
      final match = RegExp(r'max-age=(\d+)').firstMatch(cacheControl);

      if (match != null) {
        final seconds = int.tryParse(match.group(1)!);

        if (seconds != null) {
          maxAge = Duration(seconds: seconds);
        }
      }
    }

    _cacheExpiry = now.add(maxAge);

    return keys;
  }

  static Map<String, dynamic> _decodeJwtPart(String part) {
    try {
      final normalized = base64Url.normalize(part);

      final decoded = utf8.decode(
        base64Url.decode(normalized),
      );

      final json = jsonDecode(decoded);

      if (json is! Map<String, dynamic>) {
        throw Exception('JWT payload bukan object.');
      }

      return json;
    } catch (_) {
      throw Exception('JWT tidak dapat di-decode.');
    }
  }

  static void _validatePayload(Map<String, dynamic> payload) {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    final aud = payload['aud'];

    if (aud != projectId) {
      throw Exception(
        'Firebase project ID tidak cocok.',
      );
    }

    final iss = payload['iss'];

    if (iss != issuer) {
      throw Exception(
        'Firebase token issuer tidak valid.',
      );
    }

    final sub = payload['sub'];

    if (sub == null || sub is! String || sub.isEmpty) {
      throw Exception(
        'Firebase token tidak memiliki subject.',
      );
    }

    final exp = payload['exp'];

    if (exp == null || exp is! num) {
      throw Exception(
        'Firebase token tidak memiliki expiration.',
      );
    }

    if (exp.toInt() <= now) {
      throw Exception(
        'Firebase token sudah expired.',
      );
    }

    final iat = payload['iat'];

    if (iat == null || iat is! num) {
      throw Exception(
        'Firebase token tidak memiliki issued-at.',
      );
    }

    if (iat.toInt() > now + 60) {
      throw Exception(
        'Firebase token memiliki waktu issued-at yang tidak valid.',
      );
    }
  }
}

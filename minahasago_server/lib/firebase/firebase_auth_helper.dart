import 'firebase_verifier.dart';

class FirebaseAuthHelper {
  static Future<FirebaseUser> verify(String token) async {
    return FirebaseVerifier.verifyToken(token);
  }
}

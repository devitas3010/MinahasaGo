import 'package:firebase_auth/firebase_auth.dart';
import 'package:serverpod_client/serverpod_client.dart';

class FirebaseAuthProvider implements ClientAuthKeyProvider {
  final FirebaseAuth _auth;

  FirebaseAuthProvider([FirebaseAuth? auth])
      : _auth = auth ?? FirebaseAuth.instance;

  @override
  Future<String?> get authHeaderValue async {
    final user = _auth.currentUser;
    if (user == null) {
      return null;
    }
    final token = await user.getIdToken();
    if (token == null || token.isEmpty) {
      return null;
    }
    return 'Bearer $token';
  }
}

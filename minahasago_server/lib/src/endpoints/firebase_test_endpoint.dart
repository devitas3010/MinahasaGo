import 'package:serverpod/server.dart';

import '../../firebase/firebase_verifier.dart';

class FirebaseTestEndpoint extends Endpoint {
  Future<String> verifyFirebaseToken(
    Session session,
    String firebaseToken,
  ) async {
    try {
      final user = await FirebaseVerifier.verifyToken(firebaseToken);
      return 'Firebase OK | UID:${user.uid}|Email:${user.email}';
    } catch (e) {
      return 'Firebase Error: $e';
    }
  }
}

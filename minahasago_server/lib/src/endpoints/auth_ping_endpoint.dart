import 'package:serverpod/serverpod.dart';

class AuthPingEndpoint extends Endpoint {
  Future<bool> isSignedIn(Session session) async {
    // Di versi kamu, session.authenticated ada tapi tipenya bukan bool (objek / nullable).
    // Jadi kita cek null untuk dapatkan bool.
    return session.authenticated != null;
  }
}

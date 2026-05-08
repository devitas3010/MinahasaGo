import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class RoleEndpoint extends Endpoint {
  Future<void> ensureUserRole(Session session) async {
    final auth = session.authenticated;
    if (auth == null) {
      throw Exception('Not authenticated');
    }

    // String(UUID) -> UuidValue
    final userId = UuidValue.fromString(auth.userIdentifier);

    final existing = await UserRole.db.findFirstRow(
      session,
      where: (r) => r.userId.equals(userId),
    );

    if (existing != null) return;

    final role = UserRole(
      userId: userId, // ✅ UuidValue
      role: 'admin',
      createdAt: DateTime.now(),
    );

    await UserRole.db.insertRow(session, role);
  }

  Future<bool> isAdmin(Session session) async {
    final auth = session.authenticated;
    if (auth == null) return false;

    // ✅ WAJIB buat userId di sini juga
    final userId = UuidValue.fromString(auth.userIdentifier);

    final row = await UserRole.db.findFirstRow(
      session,
      where: (r) => r.userId.equals(userId),
    );

    return row?.role == 'admin';
  }
}

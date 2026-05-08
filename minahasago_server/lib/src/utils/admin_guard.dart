import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

Future<void> requireAdmin(Session session) async {
  final auth = session.authenticated;
  if (auth == null) {
    throw Exception('Unauthorized (not signed in)');
  }

  // String(UUID) -> UuidValue
  final userId = UuidValue.fromString(auth.userIdentifier);

  final role = await UserRole.db.findFirstRow(
    session,
    where: (r) => r.userId.equals(userId),
  );

  if (role == null || role.role != 'admin') {
    throw Exception('Forbidden (admin only)');
  }
}

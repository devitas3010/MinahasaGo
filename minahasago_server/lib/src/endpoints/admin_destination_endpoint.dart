import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../utils/admin_guard.dart';

class AdminDestinationEndpoint extends Endpoint {
  Future<void> _requireAdmin(Session session) async {
    // ✅ kompatibel Serverpod 3.2.2
    final signedIn = session.authenticated != null;
    if (!signedIn) {
      throw Exception('Unauthorized');
    }

    // ✅ sementara: semua user yang login dianggap admin
    // NANTI kita kunci pakai tabel role/admin
  }

  // List destinasi (boleh untuk semua user login)
  Future<List<Destination>> list(Session session) async {
    final signedIn = session.authenticated != null;
    if (!signedIn) {
      throw Exception('Unauthorized');
    }

    return Destination.db.find(
      session,
      orderBy: (t) => t.name,
    );
  }

  Future<Destination> create(Session session, Destination d) async {
    await _requireAdmin(session);

    final row = d.copyWith(createdAt: DateTime.now().toUtc());
    return Destination.db.insertRow(session, row);
  }

  Future<Destination> update(Session session, Destination d) async {
    await _requireAdmin(session);

    if (d.id == null) {
      throw Exception('Destination.id is required');
    }
    return Destination.db.updateRow(session, d);
  }

  Future<void> delete(Session session, int id) async {
    await _requireAdmin(session);

    await Destination.db.deleteWhere(
      session,
      where: (t) => t.id.equals(id),
    );
  }

  Future<Destination> addDestination(Session session, Destination d) async {
    await requireAdmin(session);

    final toInsert = d.copyWith(createdAt: DateTime.now());
    return await Destination.db.insertRow(session, toInsert);
  }

  Future<Destination> updateDestination(Session session, Destination d) async {
    await requireAdmin(session);
    return await Destination.db.updateRow(session, d);
  }

  Future<void> deleteDestination(Session session, int id) async {
    await requireAdmin(session);
    await Destination.db.deleteWhere(session, where: (t) => t.id.equals(id));
  }
}

import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart'; // ✅ TAMBAHKAN INI
import '../features/destinations/endpoints/destination_endpoint.dart';

class DestinationEndpoint extends Endpoint {
  final _impl = DestinationEndpointImpl();

  Future<int> importDestinationsFromExcel(Session session, String filePath) {
    return _impl.importDestinationsFromExcel(session, filePath);
  }

  Future<int> buildKnnGraph(Session session, {int k = 5}) {
    return _impl.buildKnnGraph(session, k: k);
  }

  // ✅ Endpoint untuk Flutter load 120 destinasi
  Future<List<Destination>> getAllDestinations(
    Session session, {
    int limit = 5000,
    int offset = 0,
  }) {
    return _impl.getAllDestinations(session, limit: limit, offset: offset);
  }

  Future<int> seedDestinationsDefault(Session session) {
    return _impl.seedDestinationsDefault(session);
  }
}

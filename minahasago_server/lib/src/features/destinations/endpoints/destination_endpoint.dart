import 'package:serverpod/serverpod.dart';
import '../../../generated/protocol.dart'; // ✅ WAJIB ADA

import '../../importing/services/excel_import_service.dart';
import '../services/graph_builder_service.dart';

class DestinationEndpointImpl {
  Future<int> importDestinationsFromExcel(
    Session session,
    String filePath,
  ) async {
    final service = ExcelImportService();
    return service.importDestinationsFromExcel(session, filePath: filePath);
  }

  Future<int> buildKnnGraph(Session session, {int k = 5}) async {
    final service = GraphBuilderService();
    return service.buildKnnGraph(session, k: k);
  }

  Future<List<Destination>> getAllDestinations(
    Session session, {
    int limit = 5000,
    int offset = 0,
  }) async {
    return Destination.db.find(
      session,
      limit: limit,
      offset: offset,
      orderBy: (t) => t.id,
    );
  }

  Future<int> seedDestinationsDefault(Session session) async {
    final service = ExcelImportService();
    // null / kosong -> ExcelImportService resolve ke data/destinasi.xlsx
    return service.importDestinationsFromExcel(session, filePath: null);
  }
}

import 'package:serverpod/serverpod.dart';
import '../features/importing/services/excel_import_service.dart';

class DevEndpoint extends Endpoint {
  // untuk sementara jangan requireLogin biar gampang
  @override
  bool get requireLogin => false;

  Future<int> importDestinations(Session session) async {
    final service = ExcelImportService();
    return service.importDestinationsFromExcel(session); // pakai default path
  }
}

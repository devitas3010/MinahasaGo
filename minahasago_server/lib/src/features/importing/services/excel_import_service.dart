import 'dart:io';

import 'package:excel/excel.dart';
import 'package:serverpod/serverpod.dart';
import 'package:path/path.dart' as p;

import '../../../generated/protocol.dart';

class ExcelImportService {
  /// Default path relatif dari root `minahasago_server`
  static const String defaultRelativeExcelPath = 'data/destinasi.xlsx';

  /// Import destinations from .xlsx
  /// - Jika [filePath] kosong / null -> pakai `data/destinasi.xlsx`
  /// - Jika [filePath] relatif -> dianggap relatif dari folder kerja server (Directory.current)
  /// Return: jumlah row berhasil di-insert.
  Future<int> importDestinationsFromExcel(
    Session session, {
    String? filePath,
  }) async {
    final resolvedPath = _resolvePath(filePath);

    final file = File(resolvedPath);
    if (!await file.exists()) {
      throw ArgumentError(
        'File Excel tidak ditemukan.\n'
        'Path input: ${filePath ?? "(null)"}\n'
        'Resolved path: $resolvedPath\n'
        'Pastikan kamu menjalankan server dari folder "minahasago_server" '
        'atau pastikan file ada di "minahasago_server/data/destinasi.xlsx".',
      );
    }
    if (!resolvedPath.toLowerCase().endsWith('.xlsx')) {
      throw ArgumentError('File harus .xlsx: $resolvedPath');
    }

    final bytes = await file.readAsBytes();
    final excel = Excel.decodeBytes(bytes);

    if (excel.tables.isEmpty) {
      throw StateError('Excel tidak punya sheet/table.');
    }

    final sheetName = excel.tables.keys.first;
    final sheet = excel.tables[sheetName];
    if (sheet == null || sheet.maxRows == 0) {
      throw StateError('Sheet "$sheetName" kosong.');
    }

    // Header row = row 0
    final headerRow = sheet.row(0);
    final headerMap = <String, int>{};
    for (var c = 0; c < headerRow.length; c++) {
      final key = _normHeader(_cellToString(headerRow[c]));
      if (key.isNotEmpty) headerMap[key] = c;
    }

    int? colIndex(List<String> candidates) {
      for (final cand in candidates) {
        final k = _normHeader(cand);
        final idx = headerMap[k];
        if (idx != null) return idx;
      }
      return null;
    }

    final colName = colIndex([
      'name',
      'nama',
      'destinasi',
      'destination',
      'title',
      'judul',
    ]);
    final colDesc = colIndex([
      'description',
      'deskripsi',
      'keterangan',
      'info',
    ]);
    final colLat = colIndex(['latitude', 'lat', 'lintang']);
    final colLon = colIndex(['longitude', 'lon', 'lng', 'bujur']);
    final colDistrict = colIndex(['district', 'kecamatan', 'wilayah']);
    final colCategory = colIndex(['category', 'kategori', 'jenis']);
    final colSource = colIndex(['source', 'sumber']);
    final colCreatedAt = colIndex([
      'createdat',
      'created_at',
      'tanggal',
      'date',
      'created',
    ]);

    if (colName == null || colLat == null || colLon == null) {
      throw StateError(
        'Kolom wajib tidak ditemukan. Minimal harus ada: name/nama, latitude/lat, longitude/lon.\n'
        'Header yang terbaca: ${headerMap.keys.toList()}',
      );
    }

    // Dedup existing
    final existing = await Destination.db.find(session);
    final existingKeys = existing
        .map((d) => _dedupKey(d.name, d.latitude, d.longitude))
        .toSet();

    final toInsert = <Destination>[];
    int skipped = 0;

    for (var r = 1; r < sheet.maxRows; r++) {
      final row = sheet.row(r);

      final name = _cleanString(_cellToString(_getCell(row, colName)));
      if (name.isEmpty) {
        skipped++;
        continue;
      }

      final lat = _cellToDouble(_getCell(row, colLat));
      final lon = _cellToDouble(_getCell(row, colLon));

      if (!_isValidLatLon(lat, lon)) {
        skipped++;
        continue;
      }

      final key = _dedupKey(name, lat!, lon!);
      final alreadyInBatch = toInsert.any(
        (d) => _dedupKey(d.name, d.latitude, d.longitude) == key,
      );

      if (existingKeys.contains(key) || alreadyInBatch) {
        skipped++;
        continue;
      }

      final desc = _cleanNullableString(_cellToString(_getCell(row, colDesc)));
      final district = _cleanNullableString(
        _cellToString(_getCell(row, colDistrict)),
      );
      final category = _cleanNullableString(
        _cellToString(_getCell(row, colCategory)),
      );
      final source = _cleanNullableString(
        _cellToString(_getCell(row, colSource)),
      );

      final createdAt =
          _cellToDateTime(_getCell(row, colCreatedAt)) ?? DateTime.now();

      toInsert.add(
        Destination(
          name: name,
          description: desc,
          latitude: lat,
          longitude: lon,
          district: district,
          category: category,
          source: source,
          createdAt: createdAt,
        ),
      );

      existingKeys.add(key);
    }

    if (toInsert.isEmpty) {
      session.log(
        'Import selesai. Tidak ada data baru. Skipped=$skipped. Path=$resolvedPath',
      );
      return 0;
    }

    await Destination.db.insert(session, toInsert);

    session.log(
      'Import selesai. Inserted=${toInsert.length}, Skipped=$skipped, Sheet=$sheetName, Path=$resolvedPath',
    );
    return toInsert.length;
  }

  /// Resolve filePath -> absolute path
  String _resolvePath(String? filePath) {
    final input = (filePath == null || filePath.trim().isEmpty)
        ? defaultRelativeExcelPath
        : filePath.trim();

    // Jika relatif, gabungkan dengan current working directory
    if (!p.isAbsolute(input)) {
      return p.normalize(p.join(Directory.current.path, input));
    }
    return p.normalize(input);
  }

  // ================== Helpers ==================

  Data? _getCell(List<Data?> row, int? col) {
    if (col == null) return null;
    if (col < 0 || col >= row.length) return null;
    return row[col];
  }

  String _normHeader(String s) {
    final x = s.trim().toLowerCase();
    return x.replaceAll(RegExp(r'[\s_\-]'), '');
  }

  String _cleanString(String s) => s.trim().replaceAll(RegExp(r'\s+'), ' ');

  String? _cleanNullableString(String s) {
    final x = _cleanString(s);
    return x.isEmpty ? null : x;
  }

  bool _isValidLatLon(double? lat, double? lon) {
    if (lat == null || lon == null) return false;
    if (lat < -90 || lat > 90) return false;
    if (lon < -180 || lon > 180) return false;
    return true;
  }

  String _dedupKey(String name, double lat, double lon) {
    final n = name.trim().toLowerCase();
    final la = (lat * 1e6).round() / 1e6;
    final lo = (lon * 1e6).round() / 1e6;
    return '$n|$la|$lo';
  }

  String _cellToString(Data? cell) {
    if (cell == null) return '';
    final v = cell.value;
    if (v == null) return '';

    if (v is TextCellValue) return v.value.toString();
    if (v is IntCellValue) return v.value.toString();
    if (v is DoubleCellValue) return v.value.toString();
    if (v is BoolCellValue) return v.value.toString();
    if (v is DateCellValue) return v.asDateTimeLocal().toIso8601String();

    return v.toString();
  }

  double? _cellToDouble(Data? cell) {
    if (cell == null) return null;
    final v = cell.value;
    if (v == null) return null;

    if (v is DoubleCellValue) return v.value;
    if (v is IntCellValue) return v.value.toDouble();
    if (v is TextCellValue) {
      final raw = v.value.toString().trim();
      if (raw.isEmpty) return null;
      final normalized = raw.replaceAll(',', '.');
      return double.tryParse(normalized);
    }

    final s = v.toString().trim();
    if (s.isEmpty) return null;
    final normalized = s.replaceAll(',', '.');
    return double.tryParse(normalized);
  }

  DateTime? _cellToDateTime(Data? cell) {
    if (cell == null) return null;
    final v = cell.value;
    if (v == null) return null;

    if (v is DateCellValue) return v.asDateTimeLocal();

    final s = _cellToString(cell).trim();
    if (s.isEmpty) return null;

    final iso = DateTime.tryParse(s);
    if (iso != null) return iso;

    final m = RegExp(
      r'^(\d{1,2})[\/\-](\d{1,2})[\/\-](\d{2,4})$',
    ).firstMatch(s);
    if (m != null) {
      final d = int.parse(m.group(1)!);
      final mo = int.parse(m.group(2)!);
      var y = int.parse(m.group(3)!);
      if (y < 100) y += 2000;
      return DateTime(y, mo, d);
    }

    return null;
  }
}

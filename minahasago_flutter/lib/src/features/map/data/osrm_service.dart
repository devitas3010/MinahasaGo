import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class OsrmService {
  // Android emulator: akses host Windows memakai 10.0.2.2
  // Jika kamu run di device fisik, ganti ke IP laptop kamu.
  static const String _baseUrl = 'http://10.0.2.2:5000';

  Future<List<LatLng>> route({
    required LatLng from,
    required LatLng to,
  }) async {
    final url = Uri.parse(
      '$_baseUrl/route/v1/driving/'
      '${from.longitude},${from.latitude};${to.longitude},${to.latitude}'
      '?overview=full&geometries=geojson',
    );

    try {
      final res = await http.get(url).timeout(const Duration(seconds: 8));
      if (res.statusCode != 200) {
        throw Exception('OSRM HTTP ${res.statusCode}');
      }

      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final code = data['code'];
      if (code != 'Ok') {
        throw Exception('OSRM code=$code');
      }

      final routes = data['routes'] as List<dynamic>;
      if (routes.isEmpty) return [];

      final geometry =
          (routes.first as Map<String, dynamic>)['geometry']
              as Map<String, dynamic>;

      final coords = geometry['coordinates'] as List<dynamic>;

      // OSRM geojson: [lon, lat]
      return coords.map((c) {
        final pair = c as List<dynamic>;
        return LatLng(
          (pair[1] as num).toDouble(),
          (pair[0] as num).toDouble(),
        );
      }).toList();
    } on http.ClientException {
      throw Exception('OSRM tidak bisa diakses');
    } catch (e) {
      rethrow;
    }
  }
}

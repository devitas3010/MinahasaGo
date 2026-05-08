import 'dart:math';

import 'package:serverpod/serverpod.dart';
import '../../../generated/protocol.dart';

class GraphBuilderService {
  Future<int> buildKnnGraph(Session session, {int k = 5}) async {
    if (k <= 0) throw ArgumentError('k harus > 0');

    final destinations = await Destination.db.find(session);
    if (destinations.length < 2) return 0;

    final nodes = destinations.where((d) => d.id != null).toList();
    if (nodes.length < 2) return 0;

    // Hapus edge lama supaya rebuild bersih
    await DestinationEdge.db.deleteWhere(
      session,
      where: (t) => t.id.notEquals(null),
    );

    final edges = <DestinationEdge>[];

    for (final from in nodes) {
      final fromId = from.id!;
      final neighbors = <_Neighbor>[];

      for (final to in nodes) {
        final toId = to.id!;
        if (toId == fromId) continue;

        final dist = _haversineKm(
          from.latitude,
          from.longitude,
          to.latitude,
          to.longitude,
        );

        neighbors.add(_Neighbor(toId: toId, distanceKm: dist));
      }

      neighbors.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
      final take = min(k, neighbors.length);

      for (var i = 0; i < take; i++) {
        final n = neighbors[i];
        edges.add(
          DestinationEdge(
            fromId: fromId,
            toId: n.toId,
            distanceKm: n.distanceKm,
          ),
        );
      }
    }

    await DestinationEdge.db.insert(session, edges);

    session.log(
      'KNN graph built: nodes=${nodes.length}, k=$k, edges=${edges.length}',
    );
    return edges.length;
  }

  double _haversineKm(double lat1, double lon1, double lat2, double lon2) {
    const r = 6371.0088;
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);

    final a =
        pow(sin(dLat / 2), 2) +
        cos(_degToRad(lat1)) * cos(_degToRad(lat2)) * pow(sin(dLon / 2), 2);

    final c = 2 * atan2(sqrt(a.toDouble()), sqrt((1 - a).toDouble()));
    return r * c;
  }

  double _degToRad(double deg) => deg * (pi / 180.0);
}

class _Neighbor {
  final int toId;
  final double distanceKm;
  _Neighbor({required this.toId, required this.distanceKm});
}

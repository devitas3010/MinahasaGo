import 'package:serverpod/serverpod.dart';
import '../../../generated/protocol.dart';

class BellmanFordService {
  final Session session;

  BellmanFordService(this.session);

  Future<RouteResult> shortestPath(int startId, int endId) async {
    if (startId == endId) {
      return RouteResult(
        pathIds: [startId],
        totalDistanceKm: 0.0,
        reachable: true,
        message: 'Start dan end sama',
      );
    }

    final destinations = await Destination.db.find(session);
    final destinationIds = destinations.map((d) => d.id!).toSet();

    if (!destinationIds.contains(startId) || !destinationIds.contains(endId)) {
      return RouteResult(
        pathIds: [],
        totalDistanceKm: 0.0,
        reachable: false,
        message: 'startId atau endId tidak ditemukan',
      );
    }

    final edges = await DestinationEdge.db.find(session);

    final Map<int, double> distance = {};
    final Map<int, int?> predecessor = {};

    for (final id in destinationIds) {
      distance[id] = double.infinity;
      predecessor[id] = null;
    }
    distance[startId] = 0.0;

    final int vCount = destinationIds.length;

    for (int i = 0; i < vCount - 1; i++) {
      bool updated = false;

      for (final edge in edges) {
        final int u = edge.fromId;
        final int v = edge.toId;
        final double w = edge.distanceKm;

        final du = distance[u]!;
        final dv = distance[v]!;

        if (du != double.infinity && du + w < dv) {
          distance[v] = du + w;
          predecessor[v] = u;
          updated = true;
        }
      }

      if (!updated) break;
    }

    if (distance[endId] == double.infinity) {
      return RouteResult(
        pathIds: [],
        totalDistanceKm: 0.0,
        reachable: false,
        message: 'Rute tidak tersedia',
      );
    }

    final List<int> path = [];
    int? current = endId;
    while (current != null) {
      path.insert(0, current);
      current = predecessor[current];
    }

    return RouteResult(
      pathIds: path,
      totalDistanceKm: distance[endId]!,
      reachable: true,
      message: 'OK',
    );
  }
}

import 'package:serverpod/serverpod.dart';

import '../features/routing/services/bellman_ford_service.dart';
import '../generated/protocol.dart';

class RoutingEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Bellman-Ford shortest path pada graph DestinationEdge.
  /// NOTE: tetap pakai signature yang sudah ada: getRoute(session, startId, endId)
  Future<RouteResult> getRoute(
    Session session,
    int startId,
    int endId,
  ) async {
    final service = BellmanFordService(session);
    return service.shortestPath(startId, endId);
  }

  /// Helper: ambil detail destinasi untuk list id (pathIds -> lat/lon)
  Future<List<Destination>> getDestinationsByIds(
    Session session, {
    required List<int> ids,
  }) async {
    if (ids.isEmpty) return [];

    return Destination.db.find(
      session,
      where: (d) => d.id.inSet(ids.toSet()),
    );
  }
}

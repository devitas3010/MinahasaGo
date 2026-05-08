class RouteResult {
  final List<int> pathIds;
  final double totalDistanceKm;
  final bool reachable;
  final String? message;

  RouteResult({
    required this.pathIds,
    required this.totalDistanceKm,
    required this.reachable,
    this.message,
  });

  Map<String, dynamic> toJson() => {
    'pathIds': pathIds,
    'totalDistanceKm': totalDistanceKm,
    'reachable': reachable,
    'message': message,
  };
}

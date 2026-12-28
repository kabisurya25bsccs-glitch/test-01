class Bus {
  final String number;
  final String route;
  final String destination;
  final int etaMinutes;
  final double distanceMeters;
  final bool accessible;

  const Bus({
    required this.number,
    required this.route,
    required this.destination,
    required this.etaMinutes,
    required this.distanceMeters,
    required this.accessible,
  });
}

class BusStop {
  final String name;
  final int stopsAway;
  final double distanceMeters;

  const BusStop({
    required this.name,
    required this.stopsAway,
    required this.distanceMeters,
  });
}

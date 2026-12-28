import "dart:async";
import "dart:math";
import "../models/bus.dart";

class TransitService {
  final _random = Random();

  final List<Bus> _approaching = const [
    Bus(number: "24B", route: "Central Station - Green Park", destination: "Green Park", etaMinutes: 2, distanceMeters: 180, accessible: true),
    Bus(number: "7", route: "Market Square - City Hospital", destination: "City Hospital", etaMinutes: 5, distanceMeters: 650, accessible: true),
    Bus(number: "12A", route: "North Gate - University", destination: "University", etaMinutes: 8, distanceMeters: 1200, accessible: false),
  ];

  final List<BusStop> _routeStops = const [
    BusStop(name: "Main Library", stopsAway: 1, distanceMeters: 350),
    BusStop(name: "Community Center", stopsAway: 2, distanceMeters: 820),
    BusStop(name: "Green Park (Your Stop)", stopsAway: 3, distanceMeters: 1400),
    BusStop(name: "Market Square", stopsAway: 4, distanceMeters: 2100),
  ];

  Future<List<Bus>> getApproachingBuses() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return _approaching;
  }

  Future<List<BusStop>> getStopsForRoute(String route) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return _routeStops;
  }

  Stream<String> nearbyBeaconAlerts() async* {
    final messages = [
      "Beacon detected: Bus 24B is approaching from 180 meters.",
      "Beacon detected: Bus 24B is at your stop. Doors opening.",
      "GPS update: You are 3 stops away from Green Park.",
      "GPS update: Next stop is Green Park. Get ready to exit.",
    ];
    for (final msg in messages) {
      await Future<void>.delayed(const Duration(seconds: 8));
      yield msg;
    }
  }

  String announceBus(Bus bus) {
    final access = bus.accessible ? "This bus is wheelchair accessible." : "Accessibility info not available.";
    return "Bus ${bus.number}, route ${bus.route}, to ${bus.destination}, arriving in ${bus.etaMinutes} minutes, ${bus.distanceMeters.toInt()} meters away. $access";
  }

  String boardAlert(Bus bus) {
    return "Boarding alert. Bus ${bus.number} to ${bus.destination} is now at your stop. Please board from the front door.";
  }

  String stopAlert(BusStop stop) {
    if (stop.stopsAway <= 1) {
      return "Next stop is ${stop.name}. Please prepare to get off now.";
    }
    return "${stop.name} is ${stop.stopsAway} stops away, about ${stop.distanceMeters.toInt()} meters.";
  }
}

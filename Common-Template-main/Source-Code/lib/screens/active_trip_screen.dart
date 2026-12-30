import "dart:async";
import "package:flutter/material.dart";
import "../models/bus.dart";
import "../services/transit_service.dart";

class ActiveTripScreen extends StatefulWidget {
  final TransitService service;
  final Bus? selectedBus;
  const ActiveTripScreen({super.key, required this.service, this.selectedBus});

  @override
  State<ActiveTripScreen> createState() => _ActiveTripScreenState();
}

class _ActiveTripScreenState extends State<ActiveTripScreen> {
  late Future<List<BusStop>> _stops;
  late Bus _bus;
  String _announcement = "Trip started. Listening for GPS and beacon stop announcements.";
  StreamSubscription<String>? _sub;
  int _highlightIndex = 0;

  @override
  void initState() {
    super.initState();
    _bus = widget.selectedBus ?? const Bus(number: "24B", route: "Central Station - Green Park", destination: "Green Park", etaMinutes: 2, distanceMeters: 180, accessible: true);
    _stops = widget.service.getStopsForRoute(_bus.route);
    _sub = widget.service.nearbyBeaconAlerts().listen((msg) {
      if (!mounted) return;
      setState(() {
        _announcement = msg;
        if (_highlightIndex < 3) _highlightIndex++;
      });
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  void _speak(String msg) {
    setState(() => _announcement = msg);
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)), backgroundColor: const Color(0xFFFFD400)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Active Trip")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF263300),
                  border: Border.all(color: const Color(0xFFFFD400), width: 3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(color: const Color(0xFFFFD400), borderRadius: BorderRadius.circular(8)),
                      child: Text(_bus.number, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Colors.black)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("On board to ${_bus.destination}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
                          const SizedBox(height: 4),
                          const Text("GPS + beacon tracking active", style: TextStyle(fontSize: 16, color: Color(0xFFFFD400), fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                    const Icon(Icons.gps_fixed, color: Color(0xFFFFD400), size: 34),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Semantics(
                liveRegion: true,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.white38)),
                  child: Row(
                    children: [
                      const Icon(Icons.record_voice_over, color: Color(0xFFFFD400), size: 30),
                      const SizedBox(width: 10),
                      Expanded(child: Text(_announcement, style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.w600))),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () => _speak(widget.service.boardAlert(_bus)),
                icon: const Icon(Icons.notifications_active, size: 28),
                label: const Text("Replay Boarding Alert"),
              ),
              const SizedBox(height: 14),
              const Text("Upcoming stops", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFFFFD400))),
              const SizedBox(height: 8),
              Expanded(
                child: FutureBuilder<List<BusStop>>(
                  future: _stops,
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return const Center(child: CircularProgressIndicator(color: Color(0xFFFFD400)));
                    final stops = snapshot.data!;
                    return ListView.separated(
                      itemCount: stops.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, i) {
                        final stop = stops[i];
                        final active = i == _highlightIndex;
                        final passed = i < _highlightIndex;
                        return Semantics(
                          label: "${stop.name}, ${stop.stopsAway} stops away",
                          button: true,
                          child: InkWell(
                            onTap: () => _speak(widget.service.stopAlert(stop)),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: active ? const Color(0xFFFFD400) : const Color(0xFF1A1A1A),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: active ? const Color(0xFFFFD400) : Colors.white38, width: 2),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    passed ? Icons.check_circle : (active ? Icons.location_on : Icons.radio_button_unchecked),
                                    color: active ? Colors.black : const Color(0xFFFFD400),
                                    size: 34,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(stop.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: active ? Colors.black : Colors.white)),
                                        const SizedBox(height: 4),
                                        Text(
                                          "${stop.stopsAway} stop(s) away • ${stop.distanceMeters.toInt()} m",
                                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: active ? Colors.black87 : Colors.white70),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(Icons.volume_up, color: active ? Colors.black : const Color(0xFFFFD400), size: 28),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

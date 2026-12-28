import "package:flutter/material.dart";
import "../models/bus.dart";
import "../services/transit_service.dart";
import "active_trip_screen.dart";

class ApproachingBusesScreen extends StatefulWidget {
  final TransitService service;
  const ApproachingBusesScreen({super.key, required this.service});

  @override
  State<ApproachingBusesScreen> createState() => _ApproachingBusesScreenState();
}

class _ApproachingBusesScreenState extends State<ApproachingBusesScreen> {
  late Future<List<Bus>> _buses;
  String _announcement = "Scanning for approaching buses using GPS and nearby beacons.";

  @override
  void initState() {
    super.initState();
    _buses = widget.service.getApproachingBuses();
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
      appBar: AppBar(title: const Text("Approaching Buses")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _AnnouncementBanner(text: _announcement),
              const SizedBox(height: 16),
              const Text("Nearby buses", style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFFFFD400))),
              const SizedBox(height: 8),
              Expanded(
                child: FutureBuilder<List<Bus>>(
                  future: _buses,
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator(color: Color(0xFFFFD400)));
                    }
                    final buses = snapshot.data!;
                    return ListView.separated(
                      itemCount: buses.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, i) {
                        final bus = buses[i];
                        final isNext = i == 0;
                        return Semantics(
                          label: "Bus ${bus.number}, ${bus.route}, arriving in ${bus.etaMinutes} minutes",
                          button: true,
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isNext ? const Color(0xFF263300) : const Color(0xFF1A1A1A),
                              border: Border.all(color: isNext ? const Color(0xFFFFD400) : Colors.white54, width: isNext ? 3 : 2),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                      decoration: BoxDecoration(color: const Color(0xFFFFD400), borderRadius: BorderRadius.circular(8)),
                                      child: Text(bus.number, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.black)),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text("To ${bus.destination}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
                                    ),
                                    if (bus.accessible) const Icon(Icons.accessible, color: Color(0xFFFFD400), size: 30),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(bus.route, style: const TextStyle(fontSize: 18, color: Colors.white70, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                Text(
                                  "${bus.etaMinutes} min away  •  ${bus.distanceMeters.toInt()} m",
                                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFFFFD400)),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        onPressed: () => _speak(widget.service.announceBus(bus)),
                                        icon: const Icon(Icons.volume_up, size: 28),
                                        label: const Text("Announce"),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          _speak(widget.service.boardAlert(bus));
                                          Navigator.push(context, MaterialPageRoute(builder: (_) => ActiveTripScreen(service: widget.service, selectedBus: bus)));
                                        },
                                        icon: const Icon(Icons.directions_walk, size: 28),
                                        label: const Text("Board"),
                                        style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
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

class _AnnouncementBanner extends StatelessWidget {
  final String text;
  const _AnnouncementBanner({required this.text});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          border: Border.all(color: const Color(0xFFFFD400), width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            const Icon(Icons.campaign, color: Color(0xFFFFD400), size: 32),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.w600))),
          ],
        ),
      ),
    );
  }
}

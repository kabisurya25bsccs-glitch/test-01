import "package:flutter/material.dart";
import "../services/transit_service.dart";
import "approaching_buses_screen.dart";
import "active_trip_screen.dart";

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TransitService _service = TransitService();
  String _lastAnnouncement = "Welcome to BusBuddy. Choose an option below.";
  bool _highContrast = true;

  void _announce(String message) {
    setState(() => _lastAnnouncement = message);
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        duration: const Duration(seconds: 4),
        backgroundColor: const Color(0xFFFFD400),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bg = _highContrast ? const Color(0xFF0B0B0B) : const Color(0xFF1B263B);
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: const Text("BusBuddy"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              iconSize: 36,
              tooltip: "Toggle contrast",
              onPressed: () {
                setState(() => _highContrast = !_highContrast);
                _announce(_highContrast ? "High contrast mode on." : "Standard contrast mode on.");
              },
              icon: Icon(_highContrast ? Icons.contrast : Icons.contrast_outlined, color: const Color(0xFFFFD400)),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                liveRegion: true,
                label: _lastAnnouncement,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    border: Border.all(color: const Color(0xFFFFD400), width: 3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.record_voice_over, color: Color(0xFFFFD400), size: 36),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _lastAnnouncement,
                          style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                "Public transport assistant for visually impaired commuters.",
                style: TextStyle(fontSize: 22, color: Colors.white, height: 1.3),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _BigAction(
                      icon: Icons.directions_bus_filled,
                      label: "Find My Bus",
                      subtitle: "Hear approaching buses and routes",
                      onPressed: () {
                        _announce("Opening approaching buses. Scanning nearby beacons and GPS.");
                        Navigator.push(context, MaterialPageRoute(builder: (_) => ApproachingBusesScreen(service: _service)));
                      },
                    ),
                    const SizedBox(height: 16),
                    _BigAction(
                      icon: Icons.navigation,
                      label: "Start My Trip",
                      subtitle: "Get boarding and stop alerts",
                      onPressed: () {
                        _announce("Starting trip. Stop announcements will use GPS and nearby beacons.");
                        Navigator.push(context, MaterialPageRoute(builder: (_) => ActiveTripScreen(service: _service)));
                      },
                    ),
                    const SizedBox(height: 16),
                    _BigAction(
                      icon: Icons.sos,
                      label: "Emergency Help",
                      subtitle: "Read aloud emergency guidance",
                      color: const Color(0xFFFFFFFF),
                      onPressed: () => _announce("Emergency help. Stay near the bus stop pole. Ask the driver for route 24B to Green Park. Press call for assistance if available."),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BigAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onPressed;
  final Color color;

  const _BigAction({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onPressed,
    this.color = const Color(0xFFFFD400),
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: "$label. $subtitle",
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.black,
          minimumSize: const Size.fromHeight(96),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 44, color: Colors.black),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.black)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.black, size: 24),
          ],
        ),
      ),
    );
  }
}

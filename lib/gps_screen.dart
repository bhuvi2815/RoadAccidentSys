import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

class GpsScreen extends StatefulWidget {
  const GpsScreen({super.key});

  @override
  State<GpsScreen> createState() => _GpsScreenState();
}

class _GpsScreenState extends State<GpsScreen> {
  Position? position;
  String status = "Fetching location...";

  @override
  void initState() {
    super.initState();
    getLocation();
  }

  Future<void> getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => status = "Location service disabled");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() => status = "Permission permanently denied");
      return;
    }

    Position pos = await Geolocator.getCurrentPosition();
    setState(() {
      position = pos;
      status = "Location Found";
    });
  }

  void openGoogleMaps() async {
    if (position == null) return;

    final url =
        "https://www.google.com/maps/search/hospitals/@${position!.latitude},${position!.longitude},15z";

    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Live GPS Tracking")),
      body: Center(
        child: position == null
            ? Text(status)
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Latitude: ${position!.latitude}"),
                  Text("Longitude: ${position!.longitude}"),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: openGoogleMaps,
                    child: const Text("🏥 Find Nearby Hospitals"),
                  ),
                ],
              ),
      ),
    );
  }
}
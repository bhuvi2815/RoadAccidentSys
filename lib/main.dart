import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Road Accident System")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Report Accident"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => LocationPage()),
            );
          },
        ),
      ),
    );
  }
}

class LocationPage extends StatefulWidget {
  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  String locationText = "Location not fetched";

  Future<void> getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => locationText = "Enable GPS");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() => locationText = "Permission denied forever");
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    setState(() {
      locationText =
          "Latitude: ${position.latitude}\nLongitude: ${position.longitude}";
    });
  }

  void openGoogleMaps() async {
    final url =
        Uri.parse("https://www.google.com/maps/search/hospitals+near+me/");
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Live GPS Tracking")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(locationText, textAlign: TextAlign.center),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: getLocation,
              child: const Text("Get Live GPS"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: openGoogleMaps,
              child: const Text("Open Google Maps (Hospitals)"),
            ),
          ],
        ),
      ),
    );
  }
}

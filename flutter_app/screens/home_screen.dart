import 'package:flutter/material.dart';
import 'map_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Accident Emergency App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text("Simulate Accident"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MapScreen()),
                );
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Find Nearby Hospitals"),
              onPressed: () async {
                final pos = await LocationService.getCurrentLocation();
                LocationService.openNearbyHospitals(
                    pos.latitude, pos.longitude);
              },
            ),
          ],
        ),
      ),
    );
  }
}
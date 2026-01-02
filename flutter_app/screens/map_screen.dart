import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../services/location_service.dart';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  LatLng? accidentLocation;

  @override
  void initState() {
    super.initState();
    loadLocation();
  }

  void loadLocation() async {
    final position = await LocationService.getCurrentLocation();
    setState(() {
      accidentLocation = LatLng(position.latitude, position.longitude);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (accidentLocation == null) {
      return Scaffold(
        appBar: AppBar(title: Text("Accident Location")),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Accident Location")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: accidentLocation!,
          zoom: 15,
        ),
        markers: {
          Marker(
            markerId: MarkerId("accident"),
            position: accidentLocation!,
            infoWindow: InfoWindow(title: "Accident Spot"),
          )
        },
      ),
    );
  }
}
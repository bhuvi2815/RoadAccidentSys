import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> sendAccidentData(
      double lat, double lng, int speed, double impact) async {
    await _db.collection("accidents").add({
      "latitude": lat,
      "longitude": lng,
      "speed": speed,
      "impact": impact,
      "timestamp": Timestamp.now(),
      "status": "reported"
    });
  }
}
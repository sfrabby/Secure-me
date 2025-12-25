import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

class HomeScreen extends StatelessWidget {
  Future<void> sendEmergencyAlert() async {
    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    String alertId = Uuid().v4();

    await FirebaseFirestore.instance.collection('alerts').doc(alertId).set({
      'latitude': position.latitude,
      'longitude': position.longitude,
      'timestamp': Timestamp.now(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Secure Me")),
      body: Center(
        child: ElevatedButton.icon(
          icon: Icon(Icons.warning, size: 32),
          label: Text("Emergency", style: TextStyle(fontSize: 24)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          ),
          onPressed: () {
            sendEmergencyAlert();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Emergency Alert Sent!")),
            );
          },
        ),
      ),
    );
  }
}

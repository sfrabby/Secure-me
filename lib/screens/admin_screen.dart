import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Admin Panel")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('alerts').orderBy('timestamp', descending: true).snapshots(),
        builder: (context, AsyncSnapshot snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          final alerts = snapshot.data.docs;
          return ListView.builder(
            itemCount: alerts.length,
            itemBuilder: (context, index) {
              final alert = alerts[index];
              return ListTile(
                leading: Icon(Icons.warning, color: Colors.red),
                title: Text("Alert at ${alert['latitude']}, ${alert['longitude']}"),
                subtitle: Text("Time: ${alert['timestamp'].toDate()}"),
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
// Placeholder for nearby detection logic

class NearbyUsersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nearby Users")),
      body: ListView(
        children: [
          ListTile(title: Text("User A (500m away)")),
          ListTile(title: Text("User B (750m away)")),
          ListTile(title: Text("User C (950m away)")),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
// In real implementation, integrate speech-to-text package

class VoiceSosButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: Icon(Icons.mic),
      label: Text("Activate Voice SOS"),
      onPressed: () {
        // Future: Trigger emergency via voice command
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Voice SOS Activated (placeholder)")),
        );
      },
    );
  }
}

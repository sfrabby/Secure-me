import 'package:flutter/material.dart';

class AdminLoginScreen extends StatelessWidget {
  final _controller = TextEditingController();

  void login(BuildContext context) {
    if (_controller.text == 'admin123') {
      Navigator.pushNamed(context, '/admin');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid admin code")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Admin Login")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(labelText: "Enter Admin Code"),
              obscureText: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Login"),
              onPressed: () => login(context),
            )
          ],
        ),
      ),
    );
  }
}

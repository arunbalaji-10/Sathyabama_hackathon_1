import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Settings", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            ListTile(
              title: Text("Notifications"),
              trailing: Switch(value: true, onChanged: (val) {}),
            ),
            ListTile(
              title: Text("Dark Mode"),
              trailing: Switch(value: false, onChanged: (val) {}),
            ),
            // Add more settings here if needed
          ],
        ),
      ),
    );
  }
}

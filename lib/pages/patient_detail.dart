import 'package:flutter/material.dart';
import '../components/vital_sign_card.dart';

class PatientDetailPage extends StatelessWidget {
  final String patientName = "Patient 104";
  final Map<String, dynamic> vitals = {
    "Heart Rate": {"value": "110 bpm", "icon": Icons.favorite, "color": Colors.red},
    "SpO₂": {"value": "92%", "icon": Icons.bubble_chart, "color": Colors.blue},
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Patient Details")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(patientName, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            ...vitals.entries.map((entry) => VitalSignCard(
                  label: entry.key,
                  value: entry.value['value'],
                  icon: entry.value['icon'],
                  color: entry.value['color'],
                )),
          ],
        ),
      ),
    );
  }
}

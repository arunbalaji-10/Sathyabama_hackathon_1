import 'package:flutter/material.dart';
import '../components/vital_sign_card.dart';

class VitalsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFF8FAFC),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Vital Signs Monitoring',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 24),
            
            // Real-time Vitals Grid
            GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              childAspectRatio: 1.5,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                VitalSignCard(
                  label: "Heart Rate",
                  value: "110 bpm",
                  icon: Icons.favorite,
                  color: Colors.red,
                ),
                VitalSignCard(
                  label: "SpO₂",
                  value: "92%",
                  icon: Icons.bubble_chart,
                  color: Colors.blue,
                ),
                VitalSignCard(
                  label: "Blood Pressure",
                  value: "120/80",
                  icon: Icons.speed,
                  color: Colors.green,
                ),
                VitalSignCard(
                  label: "Temperature",
                  value: "98.6°F",
                  icon: Icons.thermostat,
                  color: Colors.orange,
                ),
              ],
            ),
            SizedBox(height: 32),
            
            // Charts Section
            Container(
              height: 400,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Vitals Trend Over Time',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),
                    Expanded(
                      child: Center(
                        child: Text(
                          'Chart Component\n(Integrate with fl_chart or similar)',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey[600], fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

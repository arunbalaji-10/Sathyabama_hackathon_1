import 'package:flutter/material.dart';

class VitalSignCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const VitalSignCard({
    Key? key,
    required this.label,
    required this.value,
    required this.icon,
    this.color = Colors.lightBlue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.all(8),
      child: ListTile(
        leading: Icon(icon, color: color, size: 32),
        title: Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value, style: TextStyle(fontSize: 18)),
      ),
    );
  }
}

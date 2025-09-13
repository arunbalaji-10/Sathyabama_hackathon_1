import 'package:flutter/material.dart';

class AlertBanner extends StatelessWidget {
  final String message;
  final bool isCritical;

  const AlertBanner({Key? key, required this.message, this.isCritical = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: isCritical ? Colors.redAccent : Colors.yellow[700],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(isCritical ? Icons.warning : Icons.info, color: Colors.white),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

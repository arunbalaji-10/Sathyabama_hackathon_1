import 'package:flutter/material.dart';

class MedicationTracker extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final medications = [
      {
        'name': 'Aspirin 81mg',
        'patient': 'John Doe',
        'time': '08:00 AM',
        'status': 'pending',
        'priority': 'high'
      },
      {
        'name': 'Metformin 500mg',
        'patient': 'Jane Smith',
        'time': '08:30 AM',
        'status': 'administered',
        'priority': 'medium'
      },
      {
        'name': 'Lisinopril 10mg',
        'patient': 'Bob Johnson',
        'time': '09:00 AM',
        'status': 'pending',
        'priority': 'high'
      },
      {
        'name': 'Insulin',
        'patient': 'Alice Brown',
        'time': '09:15 AM',
        'status': 'overdue',
        'priority': 'critical'
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Color(0xFF4ECDC4).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.medication,
                    color: Color(0xFF4ECDC4),
                    size: 20,
                  ),
                ),
                SizedBox(width: 12),
                Text(
                  'Medication Schedule',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
                Spacer(),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.add, size: 16),
                  label: Text('Add'),
                  style: TextButton.styleFrom(
                    foregroundColor: Color(0xFF4ECDC4),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            ...medications.map((med) => _buildMedicationItem(med)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicationItem(Map<String, String> medication) {
    Color statusColor;
    IconData statusIcon;
    
    switch (medication['status']) {
      case 'administered':
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        break;
      case 'overdue':
        statusColor = Colors.red;
        statusIcon = Icons.error;
        break;
      default:
        statusColor = Colors.orange;
        statusIcon = Icons.schedule;
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(statusIcon, color: statusColor, size: 16),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medication['name']!,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  medication['patient']!,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                medication['time']!,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
              SizedBox(height: 2),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  medication['status']!.toUpperCase(),
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          if (medication['status'] == 'pending') ...[
            SizedBox(width: 8),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.check, color: Colors.green),
              iconSize: 20,
            ),
          ],
        ],
      ),
    );
  }
}

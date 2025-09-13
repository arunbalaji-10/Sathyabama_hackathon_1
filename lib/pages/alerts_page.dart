import 'package:flutter/material.dart';
import '../components/alert_banner.dart';

class AlertsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final alerts = [
      {
        'message': 'Critical: Patient #104 - Heart rate elevated to 145 BPM',
        'type': 'critical',
        'time': '2 min ago',
        'patient': 'John Doe'
      },
      {
        'message': 'Warning: Patient #87 - SpO2 below normal range (88%)',
        'type': 'warning',
        'time': '5 min ago',
        'patient': 'Jane Smith'
      },
      {
        'message': 'Info: Patient #156 - Medication reminder sent',
        'type': 'info',
        'time': '10 min ago',
        'patient': 'Bob Johnson'
      },
      {
        'message': 'Critical: Patient #301 - Blood pressure spike detected',
        'type': 'critical',
        'time': '15 min ago',
        'patient': 'Charlie Wilson'
      },
    ];

    return Container(
      color: Color(0xFFF8FAFC),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Health Alerts',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.mark_email_read),
                  label: Text('Mark All Read'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF6C5CE7),
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            
            // Filter Tabs
            Row(
              children: [
                _buildFilterTab('All', true),
                _buildFilterTab('Critical', false),
                _buildFilterTab('Warning', false),
                _buildFilterTab('Info', false),
              ],
            ),
            SizedBox(height: 24),
            
            // Alerts List
            ...alerts.map((alert) => Container(
              margin: EdgeInsets.only(bottom: 16),
              padding: EdgeInsets.all(20),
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
                border: Border.all(
                  color: _getAlertColor(alert['type']!),
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _getAlertColor(alert['type']!).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getAlertIcon(alert['type']!),
                      color: _getAlertColor(alert['type']!),
                      size: 24,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          alert['message']!,
                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Patient: ${alert['patient']} • ${alert['time']}',
                          style: TextStyle(color: Colors.grey[600], fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    onSelected: (value) {},
                    itemBuilder: (BuildContext context) => [
                      PopupMenuItem(value: 'view', child: Text('View Details')),
                      PopupMenuItem(value: 'acknowledge', child: Text('Acknowledge')),
                      PopupMenuItem(value: 'dismiss', child: Text('Dismiss')),
                    ],
                  ),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTab(String title, bool isActive) {
    return Container(
      margin: EdgeInsets.only(right: 16),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? Color(0xFF6C5CE7) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isActive ? Color(0xFF6C5CE7) : Colors.grey[300]!),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isActive ? Colors.white : Colors.grey[600],
          fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }

  Color _getAlertColor(String type) {
    switch (type) {
      case 'critical': return Colors.red;
      case 'warning': return Colors.orange;
      case 'info': return Colors.blue;
      default: return Colors.grey;
    }
  }

  IconData _getAlertIcon(String type) {
    switch (type) {
      case 'critical': return Icons.error;
      case 'warning': return Icons.warning;
      case 'info': return Icons.info;
      default: return Icons.notifications;
    }
  }
}

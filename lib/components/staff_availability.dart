import 'package:flutter/material.dart';

class StaffAvailability extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final staff = [
      {
        'name': 'Dr. Sarah Johnson',
        'role': 'Cardiologist',
        'status': 'available',
        'location': 'ICU',
        'avatar': 'SJ'
      },
      {
        'name': 'Nurse Mike Chen',
        'role': 'RN',
        'status': 'busy',
        'location': 'Room 104',
        'avatar': 'MC'
      },
      {
        'name': 'Dr. Emily Davis',
        'role': 'Emergency',
        'status': 'on-call',
        'location': 'ER',
        'avatar': 'ED'
      },
      {
        'name': 'Nurse Lisa Park',
        'role': 'RN',
        'status': 'available',
        'location': 'Ward A',
        'avatar': 'LP'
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
                    color: Color(0xFF6C5CE7).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.people_alt,
                    color: Color(0xFF6C5CE7),
                    size: 20,
                  ),
                ),
                SizedBox(width: 12),
                Text(
                  'Staff Availability',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
                Spacer(),
                _buildAvailabilityStats(staff),
              ],
            ),
            SizedBox(height: 20),
            ...staff.map((member) => _buildStaffMember(member)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailabilityStats(List<Map<String, String>> staff) {
    int available = staff.where((s) => s['status'] == 'available').length;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$available Available',
        style: TextStyle(
          color: Colors.green,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildStaffMember(Map<String, String> member) {
    Color statusColor;
    String statusText;
    
    switch (member['status']) {
      case 'available':
        statusColor = Colors.green;
        statusText = 'Available';
        break;
      case 'busy':
        statusColor = Colors.red;
        statusText = 'Busy';
        break;
      default:
        statusColor = Colors.orange;
        statusText = 'On Call';
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                backgroundColor: Color(0xFF6C5CE7),
                radius: 20,
                child: Text(
                  member['avatar']!,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member['name']!,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  member['role']!,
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
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 4),
              Text(
                member['location']!,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 10,
                ),
              ),
            ],
          ),
          SizedBox(width: 8),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.message, color: Color(0xFF6C5CE7)),
            iconSize: 20,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class BedOccupancyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final rooms = [
      {'room': '101', 'patient': 'John Doe', 'status': 'occupied', 'priority': 'critical'},
      {'room': '102', 'patient': 'Jane Smith', 'status': 'occupied', 'priority': 'stable'},
      {'room': '103', 'patient': null, 'status': 'cleaning', 'priority': null},
      {'room': '104', 'patient': 'Bob Johnson', 'status': 'occupied', 'priority': 'monitoring'},
      {'room': '105', 'patient': null, 'status': 'available', 'priority': null},
      {'room': '106', 'patient': 'Alice Brown', 'status': 'occupied', 'priority': 'stable'},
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
                    color: Color(0xFF45B7D1).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.bed,
                    color: Color(0xFF45B7D1),
                    size: 20,
                  ),
                ),
                SizedBox(width: 12),
                Text(
                  'Bed Occupancy',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
                Spacer(),
                _buildOccupancyStats(rooms),
              ],
            ),
            SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
              ),
              itemCount: rooms.length,
              itemBuilder: (context, index) => _buildRoomCard(rooms[index]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOccupancyStats(List<Map<String, String?>> rooms) {
    int occupied = rooms.where((r) => r['status'] == 'occupied').length;
    int total = rooms.length;
    double percentage = (occupied / total) * 100;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Color(0xFF45B7D1).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$occupied/$total (${percentage.toInt()}%)',
        style: TextStyle(
          color: Color(0xFF45B7D1),
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildRoomCard(Map<String, String?> room) {
    Color statusColor;
    IconData statusIcon;
    
    switch (room['status']) {
      case 'occupied':
        statusColor = _getPriorityColor(room['priority']);
        statusIcon = Icons.person;
        break;
      case 'cleaning':
        statusColor = Colors.orange;
        statusIcon = Icons.cleaning_services;
        break;
      default:
        statusColor = Colors.green;
        statusIcon = Icons.check_circle_outline;
    }

    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Room ${room['room']}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Spacer(),
              Icon(statusIcon, color: statusColor, size: 16),
            ],
          ),
          SizedBox(height: 8),
          if (room['patient'] != null) ...[
            Text(
              room['patient']!,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[700],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4),
          ],
          Container(
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              room['status']!.toUpperCase(),
              style: TextStyle(
                color: statusColor,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getPriorityColor(String? priority) {
    switch (priority) {
      case 'critical':
        return Colors.red;
      case 'monitoring':
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }
}

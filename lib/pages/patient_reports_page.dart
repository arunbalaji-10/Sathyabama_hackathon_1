import 'package:flutter/material.dart';

class PatientReportsPage extends StatefulWidget {
  @override
  _PatientReportsPageState createState() => _PatientReportsPageState();
}

class _PatientReportsPageState extends State<PatientReportsPage> {
  String selectedCategory = 'All';
  final List<String> categories = ['All', 'Lab Results', 'Imaging', 'Prescriptions', 'Checkups'];

  final List<Map<String, dynamic>> healthReports = [
    {
      'id': 1,
      'title': 'Complete Blood Count (CBC)',
      'type': 'Lab Results',
      'date': '2025-01-15',
      'doctor': 'Dr. Sarah Johnson',
      'status': 'Normal',
      'color': Color(0xFF4ECDC4),
    },
    {
      'id': 2,
      'title': 'Chest X-Ray',
      'type': 'Imaging',
      'date': '2025-01-10',
      'doctor': 'Dr. Michael Chen',
      'status': 'Clear',
      'color': Color(0xFF45B7D1),
    },
    {
      'id': 3,
      'title': 'Lipid Panel',
      'type': 'Lab Results',
      'date': '2024-12-20',
      'doctor': 'Dr. Sarah Johnson',
      'status': 'Borderline',
      'color': Color(0xFFFFB347),
    },
    {
      'id': 4,
      'title': 'Annual Physical Exam',
      'type': 'Checkups',
      'date': '2024-12-15',
      'doctor': 'Dr. Sarah Johnson',
      'status': 'Good',
      'color': Color(0xFF9B59B6),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredReports = selectedCategory == 'All' 
        ? healthReports 
        : healthReports.where((report) => report['type'] == selectedCategory).toList();

    return Container(
      color: Color(0xFFF8FAFC),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(32),
        child: Column(
          children: [
            // Filter Bar
            Container(
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.only(bottom: 24),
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
              child: Row(
                children: [
                  Icon(Icons.filter_list, color: Color(0xFF45B7D1)),
                  SizedBox(width: 12),
                  Text(
                    'Filter:',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2D3748),
                    ),
                  ),
                  SizedBox(width: 16),
                  ...categories.map((category) => Container(
                    margin: EdgeInsets.only(right: 8),
                    child: _buildFilterChip(category),
                  )).toList(),
                  Spacer(),
                  ElevatedButton.icon(
                    onPressed: _requestNewReport,
                    icon: Icon(Icons.add, size: 18),
                    label: Text('Request Report'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF45B7D1),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            
            // Reports Grid
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
              ),
              itemCount: filteredReports.length,
              itemBuilder: (context, index) => _buildReportCard(filteredReports[index]),
            ),
            
            if (filteredReports.isEmpty)
              _buildEmptyState(),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String category) {
    bool isSelected = selectedCategory == category;
    return InkWell(
      onTap: () => setState(() => selectedCategory = category),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF45B7D1) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Color(0xFF45B7D1) : Colors.grey[300]!,
          ),
        ),
        child: Text(
          category,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey[600],
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildReportCard(Map<String, dynamic> report) {
    return InkWell(
      onTap: () => _showReportDetails(report),
      borderRadius: BorderRadius.circular(16),
      child: Container(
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
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: report['color'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getReportIcon(report['type']),
                      color: report['color'],
                      size: 20,
                    ),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(report['status']).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      report['status'],
                      style: TextStyle(
                        color: _getStatusColor(report['status']),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              
              // Title and Type
              Text(
                report['title'],
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3748),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4),
              Text(
                report['type'],
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 12),
              
              // Date and Doctor
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 14, color: Colors.grey[500]),
                  SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      report['date'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.person, size: 14, color: Colors.grey[500]),
                  SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      report['doctor'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              
              Spacer(),
              
              // View Button
              Container(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _showReportDetails(report),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: report['color'],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text('View Details', style: TextStyle(fontSize: 12)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: EdgeInsets.all(40),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.assessment,
              size: 48,
              color: Colors.grey[400],
            ),
          ),
          SizedBox(height: 20),
          Text(
            'No Reports Found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2D3748),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'No reports match the selected filter',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  IconData _getReportIcon(String type) {
    switch (type) {
      case 'Lab Results': return Icons.science;
      case 'Imaging': return Icons.camera_alt;
      case 'Prescriptions': return Icons.medication;
      case 'Checkups': return Icons.health_and_safety;
      default: return Icons.description;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'normal':
      case 'clear':
      case 'good':
        return Colors.green;
      case 'borderline':
      case 'attention':
        return Colors.orange;
      case 'abnormal':
      case 'critical':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _showReportDetails(Map<String, dynamic> report) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(report['title']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Type: ${report['type']}'),
            Text('Date: ${report['date']}'),
            Text('Doctor: ${report['doctor']}'),
            Text('Status: ${report['status']}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Download'),
          ),
        ],
      ),
    );
  }

  void _requestNewReport() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Request report feature coming soon!'),
        backgroundColor: Color(0xFF45B7D1),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

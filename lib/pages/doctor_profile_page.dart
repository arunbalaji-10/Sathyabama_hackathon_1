import 'package:flutter/material.dart';
import '../components/patient_card.dart';

class DoctorProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Sample doctor data
    final Map<String, String> doctorInfo = {
      'name': 'Dr. Sarah Johnson',
      'specialization': 'Cardiologist',
      'experience': '12 years',
      'department': 'Cardiology',
      'phone': '+1 (555) 123-4567',
      'email': 'sarah.johnson@hospital.com',
      'license': 'MD-12345-2012',
      'education': 'Harvard Medical School',
      'certifications': 'Board Certified Cardiologist, Advanced Cardiac Life Support, Interventional Cardiology',
    };

    // Sample patients handled by this doctor
    final myPatients = [
      {'name': 'John Doe', 'id': '104', 'status': 'Critical', 'hr': '145', 'spo2': '94', 'condition': 'Hypertension', 'room': '204A'},
      {'name': 'Alice Brown', 'id': '203', 'status': 'Normal', 'hr': '82', 'spo2': '97', 'condition': 'Post-Surgery', 'room': '301B'},
      {'name': 'Charlie Wilson', 'id': '301', 'status': 'Warning', 'hr': '105', 'spo2': '90', 'condition': 'Heart Disease', 'room': '205C'},
      {'name': 'Emma Davis', 'id': '156', 'status': 'Normal', 'hr': '78', 'spo2': '98', 'condition': 'Recovery', 'room': '302A'},
      {'name': 'Michael Brown', 'id': '412', 'status': 'Warning', 'hr': '95', 'spo2': '91', 'condition': 'Arrhythmia', 'room': '203B'},
    ];

    return Container(
      color: Color(0xFFF8FAFC),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor Profile Header
            Container(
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
                padding: EdgeInsets.all(32),
                child: Row(
                  children: [
                    // Doctor Avatar
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF6C5CE7), Color(0xFF74B9FF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(60),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFF6C5CE7).withOpacity(0.3),
                            blurRadius: 20,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'SJ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 32),
                    
                    // Doctor Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            doctorInfo['name'] ?? 'Dr. Sarah Johnson',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2D3748),
                            ),
                          ),
                          SizedBox(height: 8),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Color(0xFF6C5CE7).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              doctorInfo['specialization'] ?? 'Cardiologist',
                              style: TextStyle(
                                color: Color(0xFF6C5CE7),
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                          Row(
                            children: [
                              _buildInfoChip(Icons.work, '${doctorInfo['experience'] ?? '12 years'} Experience'),
                              SizedBox(width: 16),
                              _buildInfoChip(Icons.local_hospital, doctorInfo['department'] ?? 'Cardiology'),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    // Quick Stats
                    Column(
                      children: [
                        _buildStatCard('Patients', '${myPatients.length}', Color(0xFF6C5CE7)),
                        SizedBox(height: 16),
                        _buildStatCard('Critical', '${myPatients.where((p) => p['status'] == 'Critical').length}', Color(0xFFFF6B6B)),
                        SizedBox(height: 16),
                        _buildStatCard('Normal', '${myPatients.where((p) => p['status'] == 'Normal').length}', Color(0xFF4ECDC4)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 32),
            
            // Doctor Details and Patients Row
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 1200) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Column - Doctor Details
                      Expanded(
                        flex: 1,
                        child: Column(
                          children: [
                            _buildContactInfo(doctorInfo),
                            SizedBox(height: 24),
                            _buildProfessionalInfo(doctorInfo),
                          ],
                        ),
                      ),
                      SizedBox(width: 32),
                      
                      // Right Column - My Patients
                      Expanded(
                        flex: 2,
                        child: _buildMyPatients(myPatients),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildContactInfo(doctorInfo),
                      SizedBox(height: 24),
                      _buildProfessionalInfo(doctorInfo),
                      SizedBox(height: 24),
                      _buildMyPatients(myPatients),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfo(Map<String, String> doctorInfo) {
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
                Icon(Icons.contact_phone, color: Color(0xFF6C5CE7)),
                SizedBox(width: 12),
                Text(
                  'Contact Information',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            _buildContactItem(Icons.phone, 'Phone', doctorInfo['phone'] ?? '+1 (555) 123-4567'),
            _buildContactItem(Icons.email, 'Email', doctorInfo['email'] ?? 'sarah.johnson@hospital.com'),
            _buildContactItem(Icons.badge, 'License', doctorInfo['license'] ?? 'MD-12345-2012'),
          ],
        ),
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Color(0xFF6C5CE7).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: Color(0xFF6C5CE7)),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF2D3748),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfessionalInfo(Map<String, String> doctorInfo) {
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
                Icon(Icons.school, color: Color(0xFF6C5CE7)),
                SizedBox(width: 12),
                Text(
                  'Professional Details',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            _buildContactItem(Icons.school, 'Education', doctorInfo['education'] ?? 'Harvard Medical School'),
            SizedBox(height: 16),
            Text(
              'Certifications',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            ...(doctorInfo['certifications'] ?? 'Board Certified Cardiologist, Advanced Cardiac Life Support, Interventional Cardiology').split(', ').map((cert) => 
              Container(
                margin: EdgeInsets.only(bottom: 8),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Color(0xFF4ECDC4).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Color(0xFF4ECDC4).withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.verified, size: 16, color: Color(0xFF4ECDC4)),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        cert,
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF4ECDC4),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildMyPatients(List<Map<String, String>> patients) {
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
                Icon(Icons.people, color: Color(0xFF6C5CE7)),
                SizedBox(width: 12),
                Text(
                  'My Patients (${patients.length})',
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
                  label: Text('Assign Patient'),
                  style: TextButton.styleFrom(
                    foregroundColor: Color(0xFF6C5CE7),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            
            // Patients List
            ...patients.map((patient) => Container(
              margin: EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.all(16),
                leading: Stack(
                  children: [
                    CircleAvatar(
                      backgroundColor: _getStatusColor(patient['status']!).withOpacity(0.2),
                      child: Text(
                        patient['name']!.split(' ').map((n) => n[0]).join('').toUpperCase(),
                        style: TextStyle(
                          color: _getStatusColor(patient['status']!),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: _getStatusColor(patient['status']!),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
                title: Row(
                  children: [
                    Text(
                      patient['name']!,
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 8),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: _getStatusColor(patient['status']!).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        patient['status']!,
                        style: TextStyle(
                          color: _getStatusColor(patient['status']!),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 4),
                    Text('ID: ${patient['id']} • Room: ${patient['room']}'),
                    SizedBox(height: 4),
                    Text('Condition: ${patient['condition']}'),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        _buildVitalChip(Icons.favorite, 'HR: ${patient['hr']}', Colors.red),
                        SizedBox(width: 8),
                        _buildVitalChip(Icons.bubble_chart, 'SpO₂: ${patient['spo2']}%', Colors.blue),
                      ],
                    ),
                  ],
                ),
                trailing: PopupMenuButton(
                  icon: Icon(Icons.more_vert, color: Colors.grey[600]),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      child: Row(
                        children: [
                          Icon(Icons.visibility, size: 16),
                          SizedBox(width: 8),
                          Text('View Details'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      child: Row(
                        children: [
                          Icon(Icons.edit, size: 16),
                          SizedBox(width: 8),
                          Text('Update Status'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      child: Row(
                        children: [
                          Icon(Icons.sms, size: 16),
                          SizedBox(width: 8),
                          Text('Send Alert'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildVitalChip(IconData icon, String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'critical':
        return Colors.red;
      case 'warning':
        return Colors.orange;
      case 'normal':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}

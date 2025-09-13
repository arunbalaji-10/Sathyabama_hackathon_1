import 'package:flutter/material.dart';

class PatientProfilePage extends StatefulWidget {
  @override
  _PatientProfilePageState createState() => _PatientProfilePageState();
}

class _PatientProfilePageState extends State<PatientProfilePage> {
  bool _isEditing = false;
  final _formKey = GlobalKey<FormState>();
  
  // Patient data
  Map<String, String> patientInfo = {
    'name': 'John Doe',
    'email': 'john.doe@email.com',
    'phone': '+1 (555) 123-4567',
    'dateOfBirth': 'March 15, 1985',
    'gender': 'Male',
    'bloodType': 'O+',
    'height': '175 cm',
    'weight': '68.5 kg',
    'address': '123 Health Street, Medical City, MC 12345',
    'emergencyContact': 'Jane Doe - +1 (555) 987-6543',
    'insurance': 'HealthCare Plus - Policy #HC123456789',
  };

  Map<String, String> medicalInfo = {
    'primaryDoctor': 'Dr. Sarah Johnson',
    'allergies': 'Penicillin, Shellfish',
    'chronicConditions': 'Hypertension',
    'currentMedications': 'Lisinopril 10mg, Aspirin 81mg',
    'lastCheckup': 'December 15, 2024',
    'nextAppointment': 'January 20, 2025',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFF8FAFC),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            _buildProfileHeader(),
            SizedBox(height: 32),
            
            // Main Content
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      _buildPersonalInfo(),
                      SizedBox(height: 24),
                      _buildMedicalInfo(),
                    ],
                  ),
                ),
                SizedBox(width: 24),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      _buildHealthSummary(),
                      SizedBox(height: 24),
                      _buildQuickActions(),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4ECDC4), Color(0xFF44A08D)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Profile Picture
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 3),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(17),
              child: Icon(
                Icons.person,
                size: 50,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: 24),
          
          // Profile Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  patientInfo['name']!,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Patient ID: P-2024-001',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Member since: January 2024',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    _buildProfileBadge('Verified', Icons.verified, Colors.green),
                    SizedBox(width: 12),
                    _buildProfileBadge('Active', Icons.circle, Colors.blue),
                  ],
                ),
              ],
            ),
          ),
          
          // Edit Button
          ElevatedButton.icon(
            onPressed: () => setState(() => _isEditing = !_isEditing),
            icon: Icon(_isEditing ? Icons.save : Icons.edit),
            label: Text(_isEditing ? 'Save' : 'Edit Profile'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Color(0xFF4ECDC4),
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileBadge(String label, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfo() {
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
                Icon(Icons.person_outline, color: Color(0xFF4ECDC4)),
                SizedBox(width: 12),
                Text(
                  'Personal Information',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            
            Form(
              key: _formKey,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: _buildInfoField('Full Name', 'name', Icons.person)),
                      SizedBox(width: 16),
                      Expanded(child: _buildInfoField('Email', 'email', Icons.email)),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _buildInfoField('Phone', 'phone', Icons.phone)),
                      SizedBox(width: 16),
                      Expanded(child: _buildInfoField('Date of Birth', 'dateOfBirth', Icons.cake)),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _buildInfoField('Gender', 'gender', Icons.wc)),
                      SizedBox(width: 16),
                      Expanded(child: _buildInfoField('Blood Type', 'bloodType', Icons.bloodtype)),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _buildInfoField('Height', 'height', Icons.height)),
                      SizedBox(width: 16),
                      Expanded(child: _buildInfoField('Weight', 'weight', Icons.monitor_weight)),
                    ],
                  ),
                  SizedBox(height: 16),
                  _buildInfoField('Address', 'address', Icons.home),
                  SizedBox(height: 16),
                  _buildInfoField('Emergency Contact', 'emergencyContact', Icons.emergency),
                  SizedBox(height: 16),
                  _buildInfoField('Insurance', 'insurance', Icons.security),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicalInfo() {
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
                Icon(Icons.medical_services, color: Color(0xFF45B7D1)),
                SizedBox(width: 12),
                Text(
                  'Medical Information',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            
            Column(
              children: [
                Row(
                  children: [
                    Expanded(child: _buildMedicalField('Primary Doctor', 'primaryDoctor', Icons.local_hospital)),
                    SizedBox(width: 16),
                    Expanded(child: _buildMedicalField('Last Checkup', 'lastCheckup', Icons.calendar_today)),
                  ],
                ),
                SizedBox(height: 16),
                _buildMedicalField('Allergies', 'allergies', Icons.warning),
                SizedBox(height: 16),
                _buildMedicalField('Chronic Conditions', 'chronicConditions', Icons.health_and_safety),
                SizedBox(height: 16),
                _buildMedicalField('Current Medications', 'currentMedications', Icons.medication),
                SizedBox(height: 16),
                _buildMedicalField('Next Appointment', 'nextAppointment', Icons.schedule),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHealthSummary() {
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
                Icon(Icons.analytics, color: Color(0xFF9B59B6)),
                SizedBox(width: 12),
                Text(
                  'Health Summary',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            
            _buildHealthMetric('BMI', '22.3', 'Normal', Colors.green),
            SizedBox(height: 16),
            _buildHealthMetric('Blood Pressure', '120/80', 'Optimal', Colors.green),
            SizedBox(height: 16),
            _buildHealthMetric('Heart Rate', '72 BPM', 'Normal', Colors.green),
            SizedBox(height: 16),
            _buildHealthMetric('Cholesterol', '180 mg/dL', 'Good', Colors.green),
            SizedBox(height: 20),
            
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green, size: 20),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Overall health status: Excellent',
                      style: TextStyle(
                        color: Colors.green[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {'title': 'Book Appointment', 'icon': Icons.calendar_today, 'color': Color(0xFF4ECDC4)},
      {'title': 'Emergency Contact', 'icon': Icons.emergency, 'color': Color(0xFFFF6B6B)},
      {'title': 'Download Records', 'icon': Icons.download, 'color': Color(0xFF45B7D1)},
      {'title': 'Update Insurance', 'icon': Icons.security, 'color': Color(0xFFFFB347)},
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
                Icon(Icons.flash_on, color: Color(0xFFFFB347)),
                SizedBox(width: 12),
                Text(
                  'Quick Actions',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            
            ...actions.map((action) => Container(
              margin: EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () => _handleQuickAction(action['title'] as String),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: (action['color'] as Color).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: (action['color'] as Color).withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(action['icon'] as IconData, color: action['color'] as Color, size: 20),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          action['title'] as String,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2D3748),
                          ),
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
                    ],
                  ),
                ),
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoField(String label, String key, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: _isEditing ? Colors.white : Colors.grey[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _isEditing ? Color(0xFF4ECDC4) : Colors.grey[300]!),
          ),
          child: TextFormField(
            initialValue: patientInfo[key],
            enabled: _isEditing,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: Color(0xFF4ECDC4), size: 20),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            onChanged: (value) => patientInfo[key] = value,
          ),
        ),
      ],
    );
  }

  Widget _buildMedicalField(String label, String key, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: _isEditing ? Colors.white : Colors.grey[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _isEditing ? Color(0xFF45B7D1) : Colors.grey[300]!),
          ),
          child: TextFormField(
            initialValue: medicalInfo[key],
            enabled: _isEditing,
            maxLines: key == 'allergies' || key == 'chronicConditions' || key == 'currentMedications' ? 2 : 1,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: Color(0xFF45B7D1), size: 20),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            onChanged: (value) => medicalInfo[key] = value,
          ),
        ),
      ],
    );
  }

  Widget _buildHealthMetric(String label, String value, String status, Color color) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3748),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  void _handleQuickAction(String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$action feature coming soon!'),
        backgroundColor: Color(0xFF4ECDC4),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

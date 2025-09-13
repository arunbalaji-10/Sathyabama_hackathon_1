import 'package:flutter/material.dart';
import 'patient_profile_page.dart';
import 'patient_appointments_page.dart';
import 'patient_vitals_page.dart';
import 'patient_medications_page.dart';
import 'patient_reports_page.dart';

class PatientDashboard extends StatefulWidget {
  @override
  _PatientDashboardState createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar Navigation
          _buildSidebar(),
          // Main Content
          Expanded(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(
                  child: _buildMainContent(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF4ECDC4), Color(0xFF44A08D)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Logo Section
          Container(
            padding: EdgeInsets.all(24),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF74B9FF), Color(0xFF0984E3)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.favorite, color: Colors.white),
                ),
                SizedBox(width: 12),
                Text(
                  'MyHealth',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Divider(color: Colors.white12),
          
          // Navigation Items
          Expanded(
            child: ListView(
              children: [
                _buildNavItem(0, Icons.dashboard, 'Dashboard'),
                _buildNavItem(1, Icons.person, 'My Profile'),
                _buildNavItem(2, Icons.calendar_today, 'Appointments'),
                _buildNavItem(3, Icons.favorite, 'Vital Signs'),
                _buildNavItem(4, Icons.medication, 'Medications'),
                _buildNavItem(5, Icons.assessment, 'Health Reports'),
              ],
            ),
          ),
          
          // Patient Profile
          Container(
            padding: EdgeInsets.all(20),
            child: InkWell(
              onTap: () => setState(() => _selectedIndex = 1),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _selectedIndex == 1 ? Colors.white.withOpacity(0.2) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: _selectedIndex == 1 ? Border.all(color: Colors.white, width: 1) : null,
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white.withOpacity(0.3),
                      child: Text('JD', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'John Doe',
                            style: TextStyle(
                              color: Colors.white, 
                              fontWeight: FontWeight.w600
                            ),
                          ),
                          Text(
                            'Patient ID: P-2024-001',
                            style: TextStyle(
                              color: Colors.white70, 
                              fontSize: 12
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white70,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String title) {
    bool isSelected = _selectedIndex == index;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: isSelected ? Border.all(color: Colors.white, width: 1) : null,
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? Colors.white : Colors.white70,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        onTap: () => setState(() => _selectedIndex = index),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      height: 80,
      padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getPageTitle(),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
                Text(
                  _getPageSubtitle(),
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          
          // Quick Actions
          Row(
            children: [
              _buildQuickActionButton(Icons.emergency, 'Emergency', Color(0xFFFF6B6B)),
              SizedBox(width: 12),
              _buildQuickActionButton(Icons.chat, 'Chat Doctor', Color(0xFF4ECDC4)),
              SizedBox(width: 12),
              _buildQuickActionButton(Icons.notifications, 'Alerts', Color(0xFFFFB347)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(IconData icon, String label, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 18),
          SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    switch (_selectedIndex) {
      case 0:
        return _buildDashboardContent();
      case 1:
        return PatientProfilePage();
      case 2:
        return PatientAppointmentsPage();
      case 3:
        return PatientVitalsPage();
      case 4:
        return PatientMedicationsPage();
      case 5:
        return PatientReportsPage();
      default:
        return _buildDashboardContent();
    }
  }

  Widget _buildDashboardContent() {
    return Container(
      color: Color(0xFFF8FAFC),
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(32),
          child: Column(
            children: [
              // Health Status Overview
              _buildHealthStatusCards(),
              SizedBox(height: 32),
              
              // Today's Schedule & Quick Stats
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: _buildTodaysSchedule(),
                  ),
                  SizedBox(width: 24),
                  Expanded(
                    flex: 1,
                    child: _buildQuickStats(),
                  ),
                ],
              ),
              SizedBox(height: 32),
              
              // Recent Activity & Health Tips
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildRecentActivity(),
                  ),
                  SizedBox(width: 24),
                  Expanded(
                    child: _buildHealthTips(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHealthStatusCards() {
    return Row(
      children: [
        Expanded(
          child: _buildHealthCard(
            'Heart Rate',
            '72 BPM',
            'Normal',
            Icons.favorite,
            Color(0xFFFF6B6B),
            true,
          ),
        ),
        SizedBox(width: 20),
        Expanded(
          child: _buildHealthCard(
            'Blood Pressure',
            '120/80',
            'Optimal',
            Icons.water_drop,
            Color(0xFF4ECDC4),
            true,
          ),
        ),
        SizedBox(width: 20),
        Expanded(
          child: _buildHealthCard(
            'Weight',
            '68.5 kg',
            'Healthy',
            Icons.monitor_weight,
            Color(0xFF45B7D1),
            true,
          ),
        ),
        SizedBox(width: 20),
        Expanded(
          child: _buildHealthCard(
            'Sleep',
            '7.5 hrs',
            'Good',
            Icons.bedtime,
            Color(0xFF9B59B6),
            true,
          ),
        ),
      ],
    );
  }

  Widget _buildHealthCard(String title, String value, String status, IconData icon, Color color, bool isGood) {
    return Container(
      padding: EdgeInsets.all(24),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (isGood ? Colors.green : Colors.orange).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: isGood ? Colors.green : Colors.orange,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3748),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodaysSchedule() {
    final appointments = [
      {'time': '09:00 AM', 'title': 'Dr. Sarah Johnson', 'type': 'Cardiology Checkup', 'status': 'upcoming'},
      {'time': '02:30 PM', 'title': 'Blood Test', 'type': 'Laboratory', 'status': 'confirmed'},
      {'time': '04:00 PM', 'title': 'Medication Pickup', 'type': 'Pharmacy', 'status': 'reminder'},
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
                Icon(Icons.calendar_today, color: Color(0xFF4ECDC4)),
                SizedBox(width: 12),
                Text(
                  'Today\'s Schedule',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
                Spacer(),
                TextButton(
                  onPressed: () => setState(() => _selectedIndex = 2),
                  child: Text('View All'),
                ),
              ],
            ),
            SizedBox(height: 20),
            ...appointments.map((appointment) => Container(
              margin: EdgeInsets.only(bottom: 16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _getStatusColor(appointment['status']!),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appointment['title']!,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          appointment['type']!,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    appointment['time']!,
                    style: TextStyle(
                      color: Color(0xFF4ECDC4),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return Column(
      children: [
        _buildStatCard('Steps Today', '8,547', '12,000 goal', Icons.directions_walk, Color(0xFF4ECDC4)),
        SizedBox(height: 16),
        _buildStatCard('Water Intake', '6 glasses', '8 glasses goal', Icons.local_drink, Color(0xFF45B7D1)),
        SizedBox(height: 16),
        _buildStatCard('Medications', '2 taken', '3 scheduled', Icons.medication, Color(0xFFFFB347)),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, String goal, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 24),
              Spacer(),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3748),
            ),
          ),
          SizedBox(height: 4),
          Text(
            goal,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivity() {
    final activities = [
      {'action': 'Blood pressure recorded', 'time': '2 hours ago', 'icon': Icons.monitor_heart},
      {'action': 'Medication taken: Lisinopril', 'time': '4 hours ago', 'icon': Icons.medication},
      {'action': 'Weight logged: 68.5 kg', 'time': '1 day ago', 'icon': Icons.monitor_weight},
      {'action': 'Sleep tracked: 7.5 hours', 'time': '1 day ago', 'icon': Icons.bedtime},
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
                Icon(Icons.history, color: Color(0xFF9B59B6)),
                SizedBox(width: 12),
                Text(
                  'Recent Activity',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            ...activities.map((activity) => Container(
              margin: EdgeInsets.only(bottom: 16),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Color(0xFF9B59B6).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(activity['icon'] as IconData, size: 16, color: Color(0xFF9B59B6)),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          activity['action']! as String,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          activity['time']! as String,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildHealthTips() {
    final tips = [
      {'tip': 'Drink 8 glasses of water daily for optimal hydration', 'icon': Icons.local_drink},
      {'tip': 'Take a 10-minute walk after meals to aid digestion', 'icon': Icons.directions_walk},
      {'tip': 'Get 7-9 hours of sleep for better recovery', 'icon': Icons.bedtime},
      {'tip': 'Take medications at the same time daily', 'icon': Icons.schedule},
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
                Icon(Icons.lightbulb, color: Color(0xFFFFB347)),
                SizedBox(width: 12),
                Text(
                  'Health Tips',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            ...tips.map((tip) => Container(
              margin: EdgeInsets.only(bottom: 16),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xFFFFB347).withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Color(0xFFFFB347).withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Icon(tip['icon'] as IconData, size: 20, color: Color(0xFFFFB347)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      tip['tip']! as String,
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF2D3748),
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'upcoming': return Color(0xFF4ECDC4);
      case 'confirmed': return Color(0xFF45B7D1);
      case 'reminder': return Color(0xFFFFB347);
      default: return Colors.grey;
    }
  }

  String _getPageTitle() {
    switch (_selectedIndex) {
      case 0: return 'My Health Dashboard';
      case 1: return 'My Profile';
      case 2: return 'Appointments';
      case 3: return 'Vital Signs';
      case 4: return 'Medications';
      case 5: return 'Health Reports';
      default: return 'My Health Dashboard';
    }
  }

  String _getPageSubtitle() {
    switch (_selectedIndex) {
      case 0: return 'Your personal health overview and daily activities';
      case 1: return 'Manage your personal information and health profile';
      case 2: return 'Schedule and manage your medical appointments';
      case 3: return 'Track and monitor your vital signs';
      case 4: return 'Manage your medications and prescriptions';
      case 5: return 'View your health reports and test results';
      default: return 'Your personal health overview and daily activities';
    }
  }
}

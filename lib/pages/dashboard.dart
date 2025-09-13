import 'package:flutter/material.dart';
import '../components/alert_banner.dart';
import '../components/vital_sign_card.dart';
import '../components/patient_card.dart';
import '../components/stats_card.dart';
import '../components/vital_signs_monitor.dart';
import '../components/emergency_panel.dart';
import '../components/medication_tracker.dart';
import '../components/bed_occupancy_widget.dart';
import '../components/staff_availability.dart';
import '../components/environmental_monitor.dart';
import 'patients_page.dart';
import 'vitals_page.dart';
import 'alerts_page.dart';
import 'analytics_page.dart';
import 'doctor_profile_page.dart';
import 'settings_page.dart';

class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  String _selectedTimeRange = '24h';
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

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
    _searchController.dispose();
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
        color: Color(0xFF1A1D29),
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
                      colors: [Color(0xFF6C5CE7), Color(0xFF74B9FF)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.health_and_safety, color: Colors.white),
                ),
                SizedBox(width: 12),
                Text(
                  'HealthMonitor',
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
                _buildNavItem(1, Icons.people, 'Patients'),
                _buildNavItem(2, Icons.favorite, 'Vitals'),
                _buildNavItem(3, Icons.warning, 'Alerts'),
                _buildNavItem(4, Icons.analytics, 'Analytics'),
                _buildNavItem(5, Icons.person, 'Doctor Profile'),
                _buildNavItem(6, Icons.settings, 'Settings'),
              ],
            ),
          ),
          
          // User Profile
          Container(
            padding: EdgeInsets.all(20),
            child: InkWell(
              onTap: () => setState(() => _selectedIndex = 5), // Navigate to Doctor Profile
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _selectedIndex == 5 ? Color(0xFF6C5CE7).withOpacity(0.2) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: _selectedIndex == 5 ? Border.all(color: Color(0xFF6C5CE7), width: 1) : null,
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Color(0xFF6C5CE7),
                      child: Text('SJ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dr. Sarah Johnson',
                            style: TextStyle(
                              color: _selectedIndex == 5 ? Colors.white : Colors.white, 
                              fontWeight: FontWeight.w600
                            ),
                          ),
                          Text(
                            'Cardiologist',
                            style: TextStyle(
                              color: _selectedIndex == 5 ? Colors.white70 : Colors.white54, 
                              fontSize: 12
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: _selectedIndex == 5 ? Colors.white : Colors.white54,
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
        color: isSelected ? Color(0xFF6C5CE7).withOpacity(0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: isSelected ? Border.all(color: Color(0xFF6C5CE7), width: 1) : null,
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? Color(0xFF6C5CE7) : Colors.white54,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white54,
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
            color: Colors.black.withOpacity(0.05),  // ✅ Fixed: Added 'color:' parameter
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
          
          // Search Bar
          Container(
            width: 300,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search patients, rooms, staff...',
                prefixIcon: Icon(Icons.search, color: Colors.grey[600], size: 20),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                hintStyle: TextStyle(fontSize: 14),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
          ),
          SizedBox(width: 16),
          
          // Time Range Selector
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedTimeRange,
                items: ['1h', '6h', '24h', '7d', '30d']
                    .map((String value) => DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        ))
                    .toList(),
                onChanged: (String? newValue) {
                  setState(() => _selectedTimeRange = newValue!);
                },
              ),
            ),
          ),
          SizedBox(width: 16),
          
          // Notifications
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.notifications_outlined),
                onPressed: () {},
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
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
        return PatientsPage();
      case 2:
        return VitalsPage();
      case 3:
        return AlertsPage();
      case 4:
        return AnalyticsPage();
      case 5:
        return DoctorProfilePage();
      case 6:
        return SettingsPage();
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
              // Alert Banners
              _buildAlertSection(),
              SizedBox(height: 24),
              
              // Stats Overview
              _buildStatsOverview(),
              SizedBox(height: 32),
              
              // Emergency Panel & Environmental Monitor
              Row(
                children: [
                  Expanded(
                    child: EmergencyPanel(),
                  ),
                  SizedBox(width: 24),
                  Expanded(
                    child: EnvironmentalMonitor(),
                  ),
                ],
              ),
              SizedBox(height: 32),
              
              // Real-time Vitals Monitor
              VitalSignsMonitor(),
              SizedBox(height: 32),
              
              // Main Dashboard Grid
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Column - Patient List & Bed Occupancy
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        _buildPatientsList(),
                        SizedBox(height: 24),
                        BedOccupancyWidget(),
                      ],
                    ),
                  ),
                  SizedBox(width: 24),
                  
                  // Right Column - Staff & Medication
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        StaffAvailability(),
                        SizedBox(height: 24),
                        MedicationTracker(),
                      ],
                    ),
                  ),
                  SizedBox(width: 24),
                  
                  // Far Right Column - Quick Actions & Recent Activity
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        _buildQuickActions(),
                        SizedBox(height: 24),
                        _buildRecentActivity(),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAlertSection() {
    final alerts = [
      {
        'message': 'Critical: Patient #104 - Heart rate elevated to 145 BPM',
        'type': 'critical',
        'time': '2 min ago'
      },
      {
        'message': 'Warning: Patient #87 - SpO2 below normal range (88%)',
        'type': 'warning',
        'time': '5 min ago'
      },
    ];

    return Column(
      children: alerts.map((alert) => Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: alert['type'] == 'critical' ? Color(0xFFFEF2F2) : Color(0xFFFFFBEB),
          border: BorderDirectional(
            start: BorderSide(
              width: 4,
              color: alert['type'] == 'critical' ? Colors.red : Colors.orange,
            ),
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              alert['type'] == 'critical' ? Icons.error : Icons.warning,
              color: alert['type'] == 'critical' ? Colors.red : Colors.orange,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    alert['message'] as String,  // ✅ Fixed: Added type casting
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  SizedBox(height: 4),
                  Text(
                    alert['time'] as String,  // ✅ Fixed: Added type casting
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text('View Details'),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildStatsOverview() {
    return Row(
      children: [
        Expanded(
          child: _buildEnhancedStatsCard(
            'Total Patients',
            '248',
            '+12',
            '4.8%',
            Icons.people,
            Color(0xFF6C5CE7),
            true,
          ),
        ),
        SizedBox(width: 20),
        Expanded(
          child: _buildEnhancedStatsCard(
            'Active Alerts',
            '23',
            '-5',
            '17.9%',
            Icons.warning,
            Color(0xFFFF6B6B),
            false,
          ),
        ),
        SizedBox(width: 20),
        Expanded(
          child: _buildEnhancedStatsCard(
            'Avg Response Time',
            '2.4m',
            '-0.3m',
            '11.1%',
            Icons.timer,
            Color(0xFF4ECDC4),
            false,
          ),
        ),
        SizedBox(width: 20),
        Expanded(
          child: _buildEnhancedStatsCard(
            'System Health',
            '99.2%',
            '+0.1%',
            '0.1%',
            Icons.health_and_safety,
            Color(0xFF45B7D1),
            true,
          ),
        ),
        SizedBox(width: 20),
        Expanded(
          child: _buildEnhancedStatsCard(
            'Bed Occupancy',
            '85%',
            '+2%',
            '2.4%',
            Icons.bed,
            Color(0xFF9B59B6),
            true,
          ),
        ),
      ],
    );
  }

  Widget _buildPatientsList() {
    final patients = [
      {'name': 'John Doe', 'id': '104', 'status': 'Critical', 'hr': '145', 'spo2': '94'},
      {'name': 'Jane Smith', 'id': '87', 'status': 'Warning', 'hr': '92', 'spo2': '88'},
      {'name': 'Bob Johnson', 'id': '156', 'status': 'Normal', 'hr': '78', 'spo2': '98'},
      {'name': 'Alice Brown', 'id': '203', 'status': 'Normal', 'hr': '82', 'spo2': '97'},
    ];

    return Container(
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
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Text(
                  'Patient Overview',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
                Spacer(),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.add),
                  label: Text('Add Patient'),
                ),
              ],
            ),
          ),
          ...patients.map((patient) => PatientCard(
            name: patient['name']!,
            id: patient['id']!,
            status: patient['status']!,
            heartRate: patient['hr']!,
            spO2: patient['spo2']!,  // ✅ Fixed: Changed from spO2 to spo2
          )),
        ],
      ),
    );
  }

  Widget _buildEnhancedStatsCard(
    String title,
    String value,
    String change,
    String changePercent,
    IconData icon,
    Color color,
    bool isPositive,
  ) {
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
                  color: (isPositive ? Colors.green : Colors.red).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isPositive ? Icons.trending_up : Icons.trending_down,
                      color: isPositive ? Colors.green : Colors.red,
                      size: 12,
                    ),
                    SizedBox(width: 2),
                    Text(
                      changePercent,
                      style: TextStyle(
                        color: isPositive ? Colors.green : Colors.red,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3748),
                ),
              ),
              SizedBox(width: 8),
              Padding(
                padding: EdgeInsets.only(bottom: 6),
                child: Text(
                  change,
                  style: TextStyle(
                    fontSize: 14,
                    color: isPositive ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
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
                    Icons.flash_on,
                    color: Color(0xFF6C5CE7),
                    size: 20,
                  ),
                ),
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
            _buildQuickActionButton(Icons.person_add, 'Add Patient', Color(0xFF6C5CE7)),
            _buildQuickActionButton(Icons.sms, 'Send Alert', Color(0xFFFF6B6B)),
            _buildQuickActionButton(Icons.file_download, 'Export Data', Color(0xFF4ECDC4)),
            _buildQuickActionButton(Icons.settings, 'Configure', Color(0xFF45B7D1)),
            _buildQuickActionButton(Icons.print, 'Print Reports', Color(0xFF9B59B6)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButton(IconData icon, String title, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {},
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 16),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: color, size: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivity() {
    final activities = [
      {'action': 'Patient #104 vitals updated', 'time': '2 min ago', 'type': 'vital'},
      {'action': 'Alert sent to Dr. Johnson', 'time': '5 min ago', 'type': 'alert'},
      {'action': 'New patient registered', 'time': '10 min ago', 'type': 'patient'},
      {'action': 'Medication administered', 'time': '15 min ago', 'type': 'medication'},
      {'action': 'System maintenance completed', 'time': '1 hour ago', 'type': 'system'},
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
                    Icons.history,
                    color: Color(0xFF4ECDC4),
                    size: 20,
                  ),
                ),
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
            ...activities.map((activity) => _buildActivityItem(activity)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(Map<String, String> activity) {
    IconData icon;
    Color color;
    
    switch (activity['type']) {
      case 'vital':
        icon = Icons.favorite;
        color = Color(0xFFFF6B6B);
        break;
      case 'alert':
        icon = Icons.warning;
        color = Color(0xFFFFB347);
        break;
      case 'patient':
        icon = Icons.person_add;
        color = Color(0xFF6C5CE7);
        break;
      case 'medication':
        icon = Icons.medication;
        color = Color(0xFF4ECDC4);
        break;
      default:
        icon = Icons.settings;
        color = Color(0xFF45B7D1);
    }

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity['action']!,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  activity['time']!,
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
    );
  }

  String _getPageTitle() {
    switch (_selectedIndex) {
      case 0: return 'Dashboard';
      case 1: return 'Patients';
      case 2: return 'Vitals';
      case 3: return 'Alerts';
      case 4: return 'Analytics';
      case 5: return 'Doctor Profile';
      case 6: return 'Settings';
      default: return 'Dashboard';
    }
  }

  String _getPageSubtitle() {
    switch (_selectedIndex) {
      case 0: return 'Real-time health monitoring overview';
      case 1: return 'Manage patient profiles and data';
      case 2: return 'Monitor vital signs and trends';
      case 3: return 'Review and manage health alerts';
      case 4: return 'Health analytics and reports';
      case 5: return 'Doctor details and assigned patients';
      case 6: return 'System configuration';
      default: return 'Real-time health monitoring overview';
    }
  }

}

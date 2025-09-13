import 'package:flutter/material.dart';

class PatientMedicationsPage extends StatefulWidget {
  @override
  _PatientMedicationsPageState createState() => _PatientMedicationsPageState();
}

class _PatientMedicationsPageState extends State<PatientMedicationsPage> with TickerProviderStateMixin {
  late TabController _tabController;
  
  final List<Map<String, dynamic>> currentMedications = [
    {
      'id': 1,
      'name': 'Lisinopril',
      'dosage': '10mg',
      'frequency': 'Once daily',
      'time': '08:00 AM',
      'prescribedBy': 'Dr. Sarah Johnson',
      'startDate': '2024-01-15',
      'endDate': 'Ongoing',
      'instructions': 'Take with or without food',
      'sideEffects': 'Dizziness, dry cough',
      'color': Color(0xFF4ECDC4),
      'taken': true,
      'nextDose': '08:00 AM Tomorrow',
    },
    {
      'id': 2,
      'name': 'Aspirin',
      'dosage': '81mg',
      'frequency': 'Once daily',
      'time': '08:00 AM',
      'prescribedBy': 'Dr. Sarah Johnson',
      'startDate': '2024-01-15',
      'endDate': 'Ongoing',
      'instructions': 'Take with food to reduce stomach irritation',
      'sideEffects': 'Stomach upset, bleeding risk',
      'color': Color(0xFFFF6B6B),
      'taken': true,
      'nextDose': '08:00 AM Tomorrow',
    },
    {
      'id': 3,
      'name': 'Vitamin D3',
      'dosage': '2000 IU',
      'frequency': 'Once daily',
      'time': '12:00 PM',
      'prescribedBy': 'Dr. Michael Chen',
      'startDate': '2024-02-01',
      'endDate': '2024-08-01',
      'instructions': 'Take with meal for better absorption',
      'sideEffects': 'Rare: nausea, weakness',
      'color': Color(0xFFFFB347),
      'taken': false,
      'nextDose': '12:00 PM Today',
    },
  ];

  final List<Map<String, dynamic>> medicationHistory = [
    {
      'name': 'Amoxicillin',
      'dosage': '500mg',
      'frequency': 'Three times daily',
      'prescribedBy': 'Dr. Emily Rodriguez',
      'startDate': '2024-11-20',
      'endDate': '2024-11-30',
      'reason': 'Bacterial infection',
      'status': 'Completed',
    },
    {
      'name': 'Ibuprofen',
      'dosage': '400mg',
      'frequency': 'As needed',
      'prescribedBy': 'Dr. Sarah Johnson',
      'startDate': '2024-10-15',
      'endDate': '2024-10-25',
      'reason': 'Pain relief',
      'status': 'Completed',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFF8FAFC),
      child: Column(
        children: [
          // Tab Bar
          Container(
            margin: EdgeInsets.all(32),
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
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: Color(0xFF9B59B6),
                borderRadius: BorderRadius.circular(12),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorPadding: EdgeInsets.all(8),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey[600],
              labelStyle: TextStyle(fontWeight: FontWeight.w600),
              tabs: [
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.medication, size: 20),
                      SizedBox(width: 8),
                      Text('Current'),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.schedule, size: 20),
                      SizedBox(width: 8),
                      Text('Schedule'),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.history, size: 20),
                      SizedBox(width: 8),
                      Text('History'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildCurrentMedicationsTab(),
                _buildScheduleTab(),
                _buildHistoryTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentMedicationsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          // Quick Stats
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Active Medications',
                  '${currentMedications.length}',
                  Icons.medication,
                  Color(0xFF9B59B6),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: _buildStatCard(
                  'Taken Today',
                  '${currentMedications.where((med) => med['taken']).length}',
                  Icons.check_circle,
                  Color(0xFF4ECDC4),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: _buildStatCard(
                  'Pending',
                  '${currentMedications.where((med) => !med['taken']).length}',
                  Icons.schedule,
                  Color(0xFFFFB347),
                ),
              ),
            ],
          ),
          SizedBox(height: 24),
          
          // Add Medication Button
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(bottom: 24),
            child: ElevatedButton.icon(
              onPressed: _showAddMedicationDialog,
              icon: Icon(Icons.add),
              label: Text('Add New Medication'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF9B59B6),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          
          // Current Medications List
          ...currentMedications.map((medication) => Container(
            margin: EdgeInsets.only(bottom: 16),
            child: _buildMedicationCard(medication),
          )).toList(),
        ],
      ),
    );
  }

  Widget _buildScheduleTab() {
    final todaySchedule = [
      {'time': '08:00 AM', 'medications': ['Lisinopril 10mg', 'Aspirin 81mg'], 'taken': true},
      {'time': '12:00 PM', 'medications': ['Vitamin D3 2000 IU'], 'taken': false},
      {'time': '06:00 PM', 'medications': [], 'taken': false},
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          // Today's Schedule Header
          Container(
            padding: EdgeInsets.all(24),
            margin: EdgeInsets.only(bottom: 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF9B59B6), Color(0xFF8E44AD)],
              ),
              borderRadius: BorderRadius.circular(16),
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
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.today, color: Colors.white, size: 32),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Today\'s Schedule',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '2/3 Taken',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Schedule Timeline
          ...todaySchedule.map((schedule) => Container(
            margin: EdgeInsets.only(bottom: 16),
            child: _buildScheduleItem(schedule),
          )).toList(),
          
          SizedBox(height: 24),
          
          // Set Reminder Button
          Container(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _showReminderDialog,
              icon: Icon(Icons.notifications),
              label: Text('Set Medication Reminders'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Color(0xFF9B59B6),
                side: BorderSide(color: Color(0xFF9B59B6)),
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          // Filter Options
          Container(
            margin: EdgeInsets.only(bottom: 24),
            padding: EdgeInsets.all(16),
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
            child: Row(
              children: [
                Icon(Icons.filter_list, color: Color(0xFF9B59B6)),
                SizedBox(width: 12),
                Text(
                  'Filter by:',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D3748),
                  ),
                ),
                SizedBox(width: 16),
                _buildFilterChip('All', true),
                SizedBox(width: 8),
                _buildFilterChip('Completed', false),
                SizedBox(width: 8),
                _buildFilterChip('Discontinued', false),
              ],
            ),
          ),
          
          // History List
          ...medicationHistory.map((medication) => Container(
            margin: EdgeInsets.only(bottom: 16),
            child: _buildHistoryCard(medication),
          )).toList(),
          
          if (medicationHistory.isEmpty)
            _buildEmptyState(
              'No Medication History',
              'Your past medications will appear here',
              Icons.history,
            ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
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
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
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
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3748),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationCard(Map<String, dynamic> medication) {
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
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                // Medication Icon
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: medication['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: medication['color'].withOpacity(0.3)),
                  ),
                  child: Icon(
                    Icons.medication,
                    color: medication['color'],
                    size: 28,
                  ),
                ),
                SizedBox(width: 16),
                
                // Medication Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medication['name'],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3748),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '${medication['dosage']} • ${medication['frequency']}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.schedule, size: 16, color: Colors.grey[500]),
                          SizedBox(width: 4),
                          Text(
                            medication['nextDose'],
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Status
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: medication['taken'] ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        medication['taken'] ? 'TAKEN' : 'PENDING',
                        style: TextStyle(
                          color: medication['taken'] ? Colors.green : Colors.orange,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    if (!medication['taken'])
                      ElevatedButton(
                        onPressed: () => _markAsTaken(medication),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: medication['color'],
                          minimumSize: Size(80, 32),
                        ),
                        child: Text('Take', style: TextStyle(fontSize: 12)),
                      ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16),
            
            // Expandable Details
            ExpansionTile(
              title: Text(
                'Medication Details',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              children: [
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildDetailRow('Prescribed by', medication['prescribedBy']),
                      _buildDetailRow('Start Date', medication['startDate']),
                      _buildDetailRow('End Date', medication['endDate']),
                      _buildDetailRow('Instructions', medication['instructions']),
                      _buildDetailRow('Side Effects', medication['sideEffects']),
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

  Widget _buildScheduleItem(Map<String, dynamic> schedule) {
    bool hasMedications = schedule['medications'].isNotEmpty;
    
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
        padding: EdgeInsets.all(20),
        child: Row(
          children: [
            // Time
            Container(
              width: 80,
              child: Column(
                children: [
                  Text(
                    schedule['time'],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3748),
                    ),
                  ),
                  SizedBox(height: 8),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: schedule['taken'] ? Colors.green : (hasMedications ? Colors.orange : Colors.grey[300]),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),
            
            // Medications
            Expanded(
              child: Container(
                padding: EdgeInsets.only(left: 20),
                child: hasMedications
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: schedule['medications'].map<Widget>((med) => Container(
                          margin: EdgeInsets.only(bottom: 4),
                          child: Text(
                            med,
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF2D3748),
                              decoration: schedule['taken'] ? TextDecoration.lineThrough : null,
                            ),
                          ),
                        )).toList(),
                      )
                    : Text(
                        'No medications scheduled',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
              ),
            ),
            
            // Action Button
            if (hasMedications && !schedule['taken'])
              ElevatedButton(
                onPressed: () => _markScheduleAsTaken(schedule),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF9B59B6),
                ),
                child: Text('Take All'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryCard(Map<String, dynamic> medication) {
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
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medication['name'],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3748),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '${medication['dosage']} • ${medication['frequency']}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    medication['status'],
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            _buildDetailRow('Prescribed by', medication['prescribedBy']),
            _buildDetailRow('Duration', '${medication['startDate']} - ${medication['endDate']}'),
            _buildDetailRow('Reason', medication['reason']),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF2D3748),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? Color(0xFF9B59B6) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Color(0xFF9B59B6) : Colors.grey[300]!,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey[600],
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildEmptyState(String title, String subtitle, IconData icon) {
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
              icon,
              size: 48,
              color: Colors.grey[400],
            ),
          ),
          SizedBox(height: 20),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2D3748),
            ),
          ),
          SizedBox(height: 8),
          Text(
            subtitle,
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

  void _markAsTaken(Map<String, dynamic> medication) {
    setState(() {
      medication['taken'] = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${medication['name']} marked as taken'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _markScheduleAsTaken(Map<String, dynamic> schedule) {
    setState(() {
      schedule['taken'] = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('All medications for ${schedule['time']} marked as taken'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _showAddMedicationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Add New Medication'),
        content: Text('Add medication feature coming soon!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showReminderDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.notifications, color: Color(0xFF9B59B6)),
            SizedBox(width: 12),
            Text('Set Reminders'),
          ],
        ),
        content: Text('Medication reminder feature coming soon!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
}

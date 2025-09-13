import 'package:flutter/material.dart';

class PatientVitalsPage extends StatefulWidget {
  @override
  _PatientVitalsPageState createState() => _PatientVitalsPageState();
}

class _PatientVitalsPageState extends State<PatientVitalsPage> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  
  String selectedPeriod = '7 days';
  final List<String> periods = ['24 hours', '7 days', '30 days', '3 months'];

  final Map<String, List<Map<String, dynamic>>> vitalsData = {
    'heartRate': [
      {'time': '6:00', 'value': 68, 'status': 'normal'},
      {'time': '9:00', 'value': 72, 'status': 'normal'},
      {'time': '12:00', 'value': 75, 'status': 'normal'},
      {'time': '15:00', 'value': 70, 'status': 'normal'},
      {'time': '18:00', 'value': 69, 'status': 'normal'},
    ],
    'bloodPressure': [
      {'time': '6:00', 'systolic': 118, 'diastolic': 78, 'status': 'optimal'},
      {'time': '12:00', 'systolic': 122, 'diastolic': 82, 'status': 'normal'},
      {'time': '18:00', 'systolic': 120, 'diastolic': 80, 'status': 'optimal'},
    ],
    'weight': [
      {'date': 'Jan 15', 'value': 68.2, 'status': 'stable'},
      {'date': 'Jan 16', 'value': 68.5, 'status': 'stable'},
      {'date': 'Jan 17', 'value': 68.3, 'status': 'stable'},
      {'date': 'Jan 18', 'value': 68.7, 'status': 'stable'},
    ],
    'temperature': [
      {'time': '6:00', 'value': 36.5, 'status': 'normal'},
      {'time': '12:00', 'value': 36.8, 'status': 'normal'},
      {'time': '18:00', 'value': 36.6, 'status': 'normal'},
    ],
  };

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFF8FAFC),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(32),
        child: Column(
          children: [
            // Period Selector
            _buildPeriodSelector(),
            SizedBox(height: 24),
            
            // Current Vitals Overview
            _buildCurrentVitals(),
            SizedBox(height: 32),
            
            // Detailed Charts
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      _buildVitalChart('Heart Rate', 'heartRate', Icons.favorite, Color(0xFFFF6B6B)),
                      SizedBox(height: 24),
                      _buildVitalChart('Blood Pressure', 'bloodPressure', Icons.water_drop, Color(0xFF4ECDC4)),
                    ],
                  ),
                ),
                SizedBox(width: 24),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      _buildVitalChart('Weight', 'weight', Icons.monitor_weight, Color(0xFF45B7D1)),
                      SizedBox(height: 24),
                      _buildVitalChart('Temperature', 'temperature', Icons.thermostat, Color(0xFFFFB347)),
                      SizedBox(height: 24),
                      _buildVitalTips(),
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

  Widget _buildPeriodSelector() {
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
      child: Row(
        children: [
          Icon(Icons.date_range, color: Color(0xFF4ECDC4)),
          SizedBox(width: 12),
          Text(
            'Time Period:',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2D3748),
            ),
          ),
          SizedBox(width: 20),
          ...periods.map((period) => Container(
            margin: EdgeInsets.only(right: 12),
            child: InkWell(
              onTap: () => setState(() => selectedPeriod = period),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: selectedPeriod == period ? Color(0xFF4ECDC4) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selectedPeriod == period ? Color(0xFF4ECDC4) : Colors.grey[300]!,
                  ),
                ),
                child: Text(
                  period,
                  style: TextStyle(
                    color: selectedPeriod == period ? Colors.white : Colors.grey[600],
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          )).toList(),
          Spacer(),
          ElevatedButton.icon(
            onPressed: _showAddVitalDialog,
            icon: Icon(Icons.add, size: 18),
            label: Text('Log Vitals'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF4ECDC4),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentVitals() {
    return Row(
      children: [
        Expanded(
          child: _buildCurrentVitalCard(
            'Heart Rate',
            '72',
            'BPM',
            'Normal',
            Icons.favorite,
            Color(0xFFFF6B6B),
            true,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: _buildCurrentVitalCard(
            'Blood Pressure',
            '120/80',
            'mmHg',
            'Optimal',
            Icons.water_drop,
            Color(0xFF4ECDC4),
            false,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: _buildCurrentVitalCard(
            'Weight',
            '68.5',
            'kg',
            'Stable',
            Icons.monitor_weight,
            Color(0xFF45B7D1),
            false,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: _buildCurrentVitalCard(
            'Temperature',
            '36.6',
            '°C',
            'Normal',
            Icons.thermostat,
            Color(0xFFFFB347),
            false,
          ),
        ),
      ],
    );
  }

  Widget _buildCurrentVitalCard(String title, String value, String unit, String status, IconData icon, Color color, bool animate) {
    Widget iconWidget = Icon(icon, color: color, size: 28);
    
    if (animate) {
      iconWidget = AnimatedBuilder(
        animation: _pulseAnimation,
        builder: (context, child) => Transform.scale(
          scale: _pulseAnimation.value,
          child: child,
        ),
        child: iconWidget,
      );
    }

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
                child: iconWidget,
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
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
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3748),
                ),
              ),
              SizedBox(width: 4),
              Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Text(
                  unit,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVitalChart(String title, String dataKey, IconData icon, Color color) {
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
                Icon(icon, color: color),
                SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
                Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Trending Up',
                    style: TextStyle(
                      color: color,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            
            // Simple chart representation
            Container(
              height: 120,
              child: _buildSimpleChart(vitalsData[dataKey]!, color),
            ),
            
            SizedBox(height: 16),
            
            // Recent readings
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recent Readings',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 12),
                ...vitalsData[dataKey]!.take(3).map((reading) => Container(
                  margin: EdgeInsets.only(bottom: 8),
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Text(
                        reading['time'] ?? reading['date'] ?? '',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                      Spacer(),
                      Text(
                        _formatReading(reading, dataKey),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2D3748),
                        ),
                      ),
                      SizedBox(width: 8),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _getStatusColor(reading['status']),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                )).toList(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimpleChart(List<Map<String, dynamic>> data, Color color) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: data.asMap().entries.map((entry) {
          int index = entry.key;
          Map<String, dynamic> reading = entry.value;
          double height = 20 + (index * 15.0); // Simple height variation
          
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 8,
                height: height,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              SizedBox(height: 8),
              Text(
                reading['time'] ?? reading['date'] ?? '',
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey[600],
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildVitalTips() {
    final tips = [
      {
        'title': 'Heart Rate Tips',
        'tip': 'Regular exercise can help maintain a healthy resting heart rate',
        'icon': Icons.favorite,
        'color': Color(0xFFFF6B6B),
      },
      {
        'title': 'Blood Pressure',
        'tip': 'Reduce sodium intake and maintain a healthy weight',
        'icon': Icons.water_drop,
        'color': Color(0xFF4ECDC4),
      },
      {
        'title': 'Weight Management',
        'tip': 'Weigh yourself at the same time each day for consistency',
        'icon': Icons.monitor_weight,
        'color': Color(0xFF45B7D1),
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
                color: (tip['color'] as Color).withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: (tip['color'] as Color).withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(tip['icon'] as IconData, size: 16, color: tip['color'] as Color),
                      SizedBox(width: 8),
                      Text(
                        tip['title'] as String,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2D3748),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text(
                    tip['tip'] as String,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      height: 1.4,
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

  String _formatReading(Map<String, dynamic> reading, String dataKey) {
    switch (dataKey) {
      case 'heartRate':
        return '${reading['value']} BPM';
      case 'bloodPressure':
        return '${reading['systolic']}/${reading['diastolic']}';
      case 'weight':
        return '${reading['value']} kg';
      case 'temperature':
        return '${reading['value']}°C';
      default:
        return '';
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'normal':
      case 'optimal':
      case 'stable':
        return Colors.green;
      case 'high':
      case 'elevated':
        return Colors.orange;
      case 'low':
      case 'critical':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _showAddVitalDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.add_circle, color: Color(0xFF4ECDC4)),
            SizedBox(width: 12),
            Text('Log New Vital Signs'),
          ],
        ),
        content: Container(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Select the vital sign you want to log:'),
              SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildVitalOption('Heart Rate', Icons.favorite, Color(0xFFFF6B6B)),
                  _buildVitalOption('Blood Pressure', Icons.water_drop, Color(0xFF4ECDC4)),
                  _buildVitalOption('Weight', Icons.monitor_weight, Color(0xFF45B7D1)),
                  _buildVitalOption('Temperature', Icons.thermostat, Color(0xFFFFB347)),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildVitalOption(String title, IconData icon, Color color) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        _showVitalInputDialog(title, icon, color);
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2D3748),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showVitalInputDialog(String title, IconData icon, Color color) {
    final TextEditingController controller = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(icon, color: color),
            SizedBox(width: 12),
            Text('Log $title'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Enter value',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: color),
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'This will be logged with the current date and time.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$title logged successfully!'),
                  backgroundColor: color,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: color),
            child: Text('Log Vital'),
          ),
        ],
      ),
    );
  }
}

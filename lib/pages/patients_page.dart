import 'package:flutter/material.dart';
import '../components/patient_card.dart';

class PatientsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final patients = [
      {'name': 'John Doe', 'id': '104', 'status': 'Critical', 'hr': '145', 'spo2': '94', 'age': '45', 'condition': 'Hypertension'},
      {'name': 'Jane Smith', 'id': '87', 'status': 'Warning', 'hr': '92', 'spo2': '88', 'age': '52', 'condition': 'Diabetes'},
      {'name': 'Bob Johnson', 'id': '156', 'status': 'Normal', 'hr': '78', 'spo2': '98', 'age': '38', 'condition': 'Healthy'},
      {'name': 'Alice Brown', 'id': '203', 'status': 'Normal', 'hr': '82', 'spo2': '97', 'age': '29', 'condition': 'Healthy'},
      {'name': 'Charlie Wilson', 'id': '301', 'status': 'Warning', 'hr': '105', 'spo2': '90', 'age': '67', 'condition': 'Heart Disease'},
      {'name': 'Diana Taylor', 'id': '412', 'status': 'Normal', 'hr': '75', 'spo2': '99', 'age': '34', 'condition': 'Healthy'},
    ];

    return Container(
      color: Color(0xFFF8FAFC),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with Add Patient Button
            Row(
              children: [
                Text(
                  'All Patients',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.person_add),
                  label: Text('Add New Patient'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF6C5CE7),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            
            // Search and Filter Bar
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search patients...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      fillColor: Colors.white,
                      filled: true,
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: 'All Status',
                      items: ['All Status', 'Critical', 'Warning', 'Normal']
                          .map((String value) => DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              ))
                          .toList(),
                      onChanged: (String? newValue) {},
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            
            // Patients Grid
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: patients.length,
              itemBuilder: (context, index) {
                final patient = patients[index];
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
                  child: PatientCard(
                    name: patient['name']!,
                    id: patient['id']!,
                    status: patient['status']!,
                    heartRate: patient['hr']!,
                    spO2: patient['spo2']!,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

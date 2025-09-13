import 'package:flutter/material.dart';

class PatientDataProvider with ChangeNotifier {
  List<Map<String, String>> _patients = [
    {"id": "104", "name": "John Doe", "heartRate": "110", "spO2": "92"},
    // Add more patient maps as needed
  ];

  List<Map<String, String>> get patients => _patients;

  Map<String, String>? getPatientById(String id) {
    return _patients.firstWhere((patient) => patient["id"] == id, orElse: () => {});
  }

  void updatePatientVital(String id, String heartRate, String spO2) {
    final index = _patients.indexWhere((patient) => patient["id"] == id);
    if (index != -1) {
      _patients[index]["heartRate"] = heartRate;
      _patients[index]["spO2"] = spO2;
      notifyListeners();
    }
  }
}

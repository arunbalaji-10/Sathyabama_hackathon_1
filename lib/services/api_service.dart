import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://your-backend-api.com"; // Replace with your actual backend URL

  Future<Map<String, dynamic>?> fetchPatientVitals(String patientId) async {
    final url = Uri.parse("$baseUrl/patients/$patientId/vitals");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      // Handle error, optionally log or return a fallback
      return null;
    }
  }

  Future<bool> updateVital(
      String patientId, String heartRate, String spO2) async {
    final url = Uri.parse("$baseUrl/patients/$patientId/vitals");
    final response = await http.put(
      url,
      body: json.encode({
        "heartRate": heartRate,
        "spO2": spO2,
      }),
      headers: {"Content-Type": "application/json"},
    );
    return response.statusCode == 200;
  }
}

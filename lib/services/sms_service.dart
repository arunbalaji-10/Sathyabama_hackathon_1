import 'dart:convert';
import 'package:http/http.dart' as http;

class SmsService {
  final String smsApiEndpoint = "https://your-sms-service.com/send"; // Replace with your SMS API endpoint
  final String authToken = "YOUR_AUTH_TOKEN"; // Replace with actual token

  Future<bool> sendAlertSms(String phoneNumber, String message) async {
    final response = await http.post(
      Uri.parse(smsApiEndpoint),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $authToken"
      },
      body: json.encode({
        "to": phoneNumber,
        "body": message,
      }),
    );
    return response.statusCode == 200;
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'styles/theme.dart';
import 'pages/login_page.dart';

class PatientMonitoringApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Patient Monitoring System',
      debugShowCheckedModeBanner: false,
      theme: appTheme.copyWith(
        // Ensure proper icon theme for Material Icons
        iconTheme: IconThemeData(
          color: Colors.black87,
          size: 24.0,
        ),
        // Ensure proper text rendering for emojis
        textTheme: appTheme.textTheme.copyWith(
          bodyLarge: TextStyle(
            fontFamily: 'Roboto',
            fontFamilyFallback: ['NotoColorEmoji', 'Apple Color Emoji', 'Segoe UI Emoji'],
          ),
          bodyMedium: TextStyle(
            fontFamily: 'Roboto',
            fontFamilyFallback: ['NotoColorEmoji', 'Apple Color Emoji', 'Segoe UI Emoji'],
          ),
          bodySmall: TextStyle(
            fontFamily: 'Roboto',
            fontFamilyFallback: ['NotoColorEmoji', 'Apple Color Emoji', 'Segoe UI Emoji'],
          ),
        ),
      ),
      home: LoginPage(),
    );
  }
}

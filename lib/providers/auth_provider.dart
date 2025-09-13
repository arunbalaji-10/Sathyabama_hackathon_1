import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  String? _userId;
  bool _isLoggedIn = false;

  String? get userId => _userId;
  bool get isLoggedIn => _isLoggedIn;

  void login(String username, String password) {
    // TODO: Implement actual authentication logic
    if (username == "doctor" && password == "secure") {
      _userId = "doctor_01";
      _isLoggedIn = true;
      notifyListeners();
    }
  }

  void logout() {
    _userId = null;
    _isLoggedIn = false;
    notifyListeners();
  }
}

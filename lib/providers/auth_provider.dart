import 'package:finalproject/models/user_model.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  final UserModel _user = UserModel();

  UserModel get user => _user;

  // Method to login
  void login(String username, String password) {
    if (username == 'user' && password == 'password') {
      _user.isLoggedIn = true;
      _user.errorMessage = '';
    } else {
      _user.isLoggedIn = false;
      _user.errorMessage = "Invalid credentials";
    }
    notifyListeners(); // Notify UI about state changes
  }

  void logout() {
    _user.isLoggedIn = false;
    notifyListeners();
  }
}

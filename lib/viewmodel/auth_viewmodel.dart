import 'dart:io';

import 'package:cotiza_app/data/auth_firebase_service.dart';
import 'package:cotiza_app/model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthFirebaseService _service = AuthFirebaseService();
  bool loading = false;
  String? error;

  Future<bool> registerUser({
    required String name,
    required String email,
    required String password,
    required String role,
    required File firma,
  }) async {
    try {
      loading = true;
      notifyListeners();
      final user = UserModel(name: name, email: email, role: role);
      await _service.registerUser(
        email: email,
        password: password,
        user: user,
        firma: firma,
      );

      loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      error = e.toString();
      loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      loading = true;
      notifyListeners();
      await _service.login(email: email, password: password);
      loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      error = e.toString();
      loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('remember'); // LIMPIAMOS
    await _service.logout();
  }
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/services/firebase_services.dart';


class AuthViewModel extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();

  String? error;

  User? get currentUser => _firebaseService.currentUser;

  Future<bool> login(String email, String password) async {
    try {
      await _firebaseService.login(email, password);
      notifyListeners();
      return true;
    } catch (e) {
      error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> signUp(String email, String password) async {
    try {
      await _firebaseService.signUp(email, password);
      notifyListeners();
      return true;
    } catch (e) {
      error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> resetPassword(String email) async {
    await _firebaseService.resetPassword(email);
  }

  Future<void> logout() async {
    await _firebaseService.logout();
    notifyListeners();
  }
}

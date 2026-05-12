import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager_application/service/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  String? _token;
  String? _userId;

  bool _isLoading = false;
  String _errorMessage = "";

  bool get isAuthenticated => _token != null;

  String? get token => _token;
  String? get userId => _userId;

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<bool> login(String username, String password) async {
    _setLoading(true);
    _errorMessage = "";

    try {
      final response = await _authService.login(username, password);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        _token = data['data']['accessToken'];
        _userId = data['data']['user']['userId'];
        print("the token is $_token");
        _setLoading(false);
        return true;
      } else if (response.statusCode == 401) {
        _errorMessage = 'Invalid credentials. Please try again.';
      } else {
        _errorMessage = 'Server error: ${response.statusCode}';
      }
    } catch (e) {
      print("ERROR: $e");
      _errorMessage = 'Cannot reach server. Check your connection.';
    }
    _setLoading(false);
    return false;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void logout() {
    _token = null;
    notifyListeners();
  }
}

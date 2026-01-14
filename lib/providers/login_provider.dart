import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:tgp_farm_app_flutter_backend/models/loginModel.dart';
import 'package:tgp_farm_app_flutter_backend/network/api_service.dart';

class LoginProvider with ChangeNotifier {
  final ApiService apiService = ApiService();
  bool isLoading = false;

  Future<LoginModel> loginUser(String email, String password) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await apiService.post('/login', {
        'email': email,
        'password': password,
      });

      final data = jsonDecode(response.body);
      final loginResponse = LoginModel.fromJson(data);

      if (loginResponse.status && loginResponse.token != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', loginResponse.token!);
        if (loginResponse.user?.role != null) {
          await prefs.setString('role', loginResponse.user!.role);
        }
      }

      return loginResponse;
    } catch (e) {
      return LoginModel(status: false, message: "Error: ${e.toString()}");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

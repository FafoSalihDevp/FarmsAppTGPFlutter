import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tgp_farm_app_flutter_backend/models/registerModel.dart';
import 'package:tgp_farm_app_flutter_backend/network/api_service.dart';

class RegisterProvider with ChangeNotifier {
  bool isLoading = false;

  Future<RegisterModel> registerFarmer(Map<String, dynamic> data) async {
    isLoading = true;
    notifyListeners();
    try {
      final response = await ApiService().post('/farmer/register', data);
      final jsonData = jsonDecode(response.body);
      return RegisterModel.fromJson(jsonData);
    } catch (e) {
      return RegisterModel(success: false, message: e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<RegisterModel> registerCustomer(Map<String, dynamic> data) async {
    isLoading = true;
    notifyListeners();
    try {
      final response = await ApiService().post('/customer/register', data);
      final jsonData = jsonDecode(response.body);
      return RegisterModel.fromJson(jsonData);
    } catch (e) {
      return RegisterModel(success: false, message: e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

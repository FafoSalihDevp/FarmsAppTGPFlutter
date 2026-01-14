import 'package:tgp_farm_app_flutter_backend/models/userData.dart';

class LoginModel {
  final bool status;
  final String? token;
  final String? message;
  final User? user;

  LoginModel({required this.status, this.token, this.message, this.user});

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    status: json['status'] ?? false,
    token: json['auth_token'],
    message: json['message'],
    user: json['user'] != null ? User.fromJson(json['user']) : null,
  );
}

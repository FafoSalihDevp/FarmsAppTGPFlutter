
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tgp_farm_app_flutter_backend/core/config/api_config.dart';

class ApiService {
  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("auth_token");
  }

  Future<http.Response> get(String endpoint) async {
    final token = await _getToken();
    return http.get(
      Uri.parse("$baseUrl$endpoint"),
      headers: {
        "Accept": "application/json",
        if (token != null) "Authorization": "Bearer $token",
      },
    );
  }

  Future<http.Response> post(String endpoint, Map body) async {
    final token = await _getToken();
    return http.post(
      Uri.parse("$baseUrl$endpoint"),
      body: body,
      headers: {
        "Accept": "application/json",
        if (token != null) "Authorization": "Bearer $token",
      },
    );
  }

 
}

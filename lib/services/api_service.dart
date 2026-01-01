// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiClient {
  final String baseUrl;

  ApiClient({required this.baseUrl});

  // fetchUser now accepts an ID to build the URL dynamically
  Future<UserResponse> fetchUser(String userId) async {
    final url = Uri.parse('$baseUrl/caddayn/mock/users/$userId');

    try {
      final response = await http.get(url);
      final jsonMap = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return UserResponse.fromJson(jsonMap);
      } else {
        final errorMsg = jsonMap['error'] as String? ??
            "Server Error: ${response.statusCode}";

        return UserResponse(
          success: false,
          error: errorMsg,
          data: null, // FIXED: no Data.empty()
        );
      }
    } catch (e) {
      return UserResponse(
        success: false,
        error: 'Something went wrong', // simple & clear
        data: null, // FIXED
      );
    }
  }
}

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
  static const String baseUrl =
      'https://2fa0d036-25f8-4bc9-80a4-ff1726e4e097.mock.pstmn.io/caddayn/mock/users';

  Future<User> fetchUser(String userId) async {
    final url = Uri.parse('$baseUrl/$userId');

    final response = await http.get(url).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['success'] == true && data['data']?['user'] != null) {
        return User.fromJson(data['data']['user']);
      } else {
        throw Exception("Something went wrong!!");
      }
    } else {
      throw Exception("No user found");
    }
  }
}

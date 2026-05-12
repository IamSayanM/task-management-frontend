import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:task_manager_application/util/application_constants.dart';

class AuthService {
  Future login(String username, String password) async {
    try {
      final url = Uri.parse(ApplicationConstants.loginUrl);
      print("url is $url");

      Map<String, String> body = {'email': username, 'password': password};

      Map<String, String> headers = {"Content-Type": "application/json"};
      final response = await http.post(
        url,
        body: jsonEncode(body),
        headers: headers,
      );
      print("response body: ${response.body}");
      print("status: ${response.statusCode}");
      return response;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }
}

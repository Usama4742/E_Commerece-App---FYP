import 'dart:convert';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:http/http.dart' as http; // Import http package

class THttpHelpers {
  static const String _baseUrl = 'http://your-APIs-base-usrl.com'; //replace with original api url

  //Helper method to make a GET request
  static Future<Map<String, dynamic>> get(String endpoint) async {
    final response = await http.get(Uri.parse('$_baseUrl/$endpoint'));
    return _handleResponse(response); // Corrected typo here
  }

  // Method to handle POST request
  static Future<Map<String, dynamic>> post(String endpoint, dynamic data ) async {
    final response = await http.post(
        Uri.parse('$_baseUrl/$endpoint'),
      headers: {'Content-type' : 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);

    }
  // Method to handle DELETE request
    static Future<Map<String, dynamic>> delete(String endpoint) async {
    final response = await http.delete(Uri.parse('$_baseUrl/$endpoint'));
    return _handleResponse(response);
  }

  //Handle the HTTP response
static Map<String, dynamic>_handleResponse(http.Response response) {
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else{
      throw Exception('Failed to load data: ${response.statusCode}');

    }
  }
}


import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:spiceglen_admin/global/Api/api.dart';

class ApiService {
  Future<Map<String, dynamic>> login(String email, String password) async {
    final String url = "${ApiConstants.baseUrl}/admin/login";
    
    try {
      print("Making request to: $url"); // Debug log
      print("Request body: ${jsonEncode({"username": email, "password": password})}"); // Debug log
      
      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({
          "username": email, 
          "password": password
        }),
      );

      print("Response status: ${response.statusCode}"); // Debug log
      print("Response body: ${response.body}"); // Debug log

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        
        // Check if response is valid
        if (responseData.isNotEmpty) {
          return responseData;
        } else {
          throw Exception("Empty response received from server");
        }
      } else if (response.statusCode == 422) {
        final Map<String, dynamic> errorData = jsonDecode(response.body);
        throw Exception("Validation Error: ${errorData['message'] ?? 'Invalid credentials'}");
      } else if (response.statusCode == 401) {
        throw Exception("Invalid username or password");
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } catch (e) {
      if (e.toString().contains('Exception:')) {
        rethrow;
      }
      throw Exception("Network error: Please check your internet connection");
    }
  }
}
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:spiceglen_admin/global/Api/api.dart';
import '../models/dashboard_model.dart';

class ApiService {
  //static const String baseUrl = "https://yourapi.com"; // put your base url here

  static Future<DashboardModel?> fetchDashboardData() async {
     final String url = "${ApiConstants.baseUrl}/admin/product-list";
    try {
      var response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        return DashboardModel.fromJson(data);
      } else {
        print("API Error: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("API Exception: $e");
      return null;
    }
  }
}

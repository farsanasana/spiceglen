
import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:spiceglen_admin/global/Api/api.dart';

class ProductService {
  // Replace this with your actual token from login response
  static const String adminToken = "758|1NutJxRiRRbYZRyk2ayFXWtjVrc9kSf0S7kULiSz45d042ec";

  static Map<String, String> get headers => {
        'Authorization': 'Bearer $adminToken',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  static Future<Map<String, dynamic>?> getProductByBarcode(String barcode) async {
    final String url = "${ApiConstants.baseUrl}/admin/barcode-filter";
    
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode({
          'barcode': barcode,
        }),
      );

      log("📡 Request to $url with barcode: $barcode");
      log("📥 Response (${response.statusCode}): ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        // Check if the API call was successful
        if (data['success'] == true) {
          // Check if data array is not empty
          if (data['data'] is List && (data['data'] as List).isNotEmpty) {
            final productData = data['data'][0]; // Get first product from array
            
            // Convert to Map<String, dynamic> safely
            if (productData is Map<String, dynamic>) {
              return productData;
            } else if (productData is Map) {
              return Map<String, dynamic>.from(productData);
            }
            
            return null;
          } else {
            log("ℹ️ No products found for barcode: $barcode");
            return null; // No products found
          }
        } else {
          log("❌ API returned success: false");
          return null;
        }
      } else {
        log("❌ API returned error code: ${response.statusCode}");
        log("❌ Error response: ${response.body}");
        return null;
      }
    } catch (e) {
      log("❌ Exception in getProductByBarcode: $e");
      return null;
    }
  }



static Future<bool> updateStock(String productId, int addedStock) async {
  final String url = "${ApiConstants.baseUrl}/admin/update-stock";

  try {
    final body = jsonEncode({
      'product_id': productId,  // ✅ correct key
      'quantity': addedStock,   // ✅ backend wants "quantity"
    });

    final response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: body,
    );

    print("📡 Stock update response (${response.statusCode}): ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['success'] == true;
    }
    return false;
  } catch (e) {
    print("❌ Exception in updateStock: $e");
    return false;
  }
}

static Future<bool> updateExpiry(String productId, String expiryDate) async {
  final String url = "${ApiConstants.baseUrl}/admin/update-expiry";

  try {
    final body = jsonEncode({
      'product_id': productId,     // ✅ correct key
      'expiry_date': expiryDate,   // format YYYY-MM-DD
    });

    final response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: body,
    );

    print("📡 Expiry update response (${response.statusCode}): ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['success'] == true;
    }
    return false;
  } catch (e) {
    print("❌ Exception in updateExpiry: $e");
    return false;
  }
}


}
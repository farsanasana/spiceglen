

// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:spiceglen_admin/global/Api/api.dart';

// class ProductService {
//   //static const String baseUrl = 'https://yourapi.com'; // replace with your actual API
//   static const String adminToken = "admin_token";

//   static Map<String, String> get headers => {
//         'Authorization': 'Bearer $adminToken',
//         //'Content-Type': 'application/json',
//       };

  

// static Future<String?> getProductIdByBarcode(String barcode) async {
//   final String url = "${ApiConstants.baseUrl}/admin/barcode-filter";
  
//   try {
//     final response = await http.post(
//       Uri.parse(url),
//       headers: {
//         'Authorization': 'Bearer $adminToken',
//       },
//       body: {
//         'barcode': barcode,
//       },
//     );

//     print("📡 Request to $url with barcode: $barcode");
//     print("📥 Response (${response.statusCode}): ${response.body}"); // Added .body to see actual response

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
      
//       // Check if the API call was successful
//       if (data['success'] == true) {
//         // Check if data array is not empty
//         if (data['data'] is List && data['data'].isNotEmpty) {
//           final productData = data['data'][0]; // Get first product from array
          
//           if (productData['productId'] != null) {
//             return productData['productId'].toString();
//           } else if (productData['id'] != null) {
//             return productData['id'].toString();
//           }
          
//           print("⚠️ Product data found but no productId or id field");
//         } else {
//           print("ℹ️ No products found for barcode: $barcode");
//           return null; // No products found
//         }
//       } else {
//         print("❌ API returned success: false");
//       }
//     } else {
//       print("❌ API returned error code: ${response.statusCode}");
//       print("❌ Error response: ${response.body}");
//     }
//   } catch (e) {
//     print("❌ Exception in getProductIdByBarcode: $e");
//   }

//   return null;
// }

//   // 2. Get product details
//   // static Future<Map<String, dynamic>?> getProductDetails(String id) async {
//   //   final String url = "${ApiConstants.baseUrl}/admin/product/$id";

//   //   final response = await http.get(Uri.parse(url), headers: headers);
//   //   if (response.statusCode == 200) {
//   //     return jsonDecode(response.body);
//   //   }
//   //   return null;
//   // }

// // In api_services_product.dart
// static Future<Map<String, dynamic>?> getProductDetails(String id) async {
//   final String url = "${ApiConstants.baseUrl}/admin/products/$id";
  
//   try {
//     final response = await http.get(
//       Uri.parse(url),
//       headers: {
//         'Authorization': 'Bearer $adminToken',
//       },
//     );

//     print("📡 Fetching product details from: $url");
//     print("📥 Response (${response.statusCode}): ${response.body}");

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
      
//       // Check if API call was successful
//       if (data['success'] == true) {
//         // Extract product data from the 'data' field
//         if (data['data'] != null && data['data'] is Map<String, dynamic>) {
//           return data['data']; // Return the product data
//         } else {
//           print("⚠️ Product data is null or not in expected format");
//           return null;
//         }
//       } else {
//         print("❌ API returned success: false");
//         return null;
//       }
//     } else {
//       print("❌ API returned error code: ${response.statusCode}");
//       print("❌ Error response: ${response.body}");
//       return null;
//     }
//   } catch (e) {
//     print("❌ Exception in getProductDetails: $e");
//     return null;
//   }
// }

//   // 3. Update stock
//   static Future<bool> updateStock(String productId, int addedStock) async {
//     final String url = "${ApiConstants.baseUrl}/admin/update-stock";
//     final body = jsonEncode({
//       'productId': productId,
//       'stock': addedStock,
//     });

//     final response = await http.post(Uri.parse(url), headers: headers, body: body);
//     return response.statusCode == 200;
//   }
// }



import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:spiceglen_admin/global/Api/api.dart';

class ProductService {
  static const String adminToken = "admin_token";

  static Map<String, String> get headers => {
        'Authorization': 'Bearer $adminToken',
        'Content-Type': 'application/json',
      };

  static Future<String?> getProductIdByBarcode(String barcode) async {
    final String url = "${ApiConstants.baseUrl}/admin/barcode-filter";
    
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $adminToken',
        },
        body: {
          'barcode': barcode,
        },
      );

      print("📡 Request to $url with barcode: $barcode");
      print("📥 Response (${response.statusCode}): ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        // Check if the API call was successful
        if (data['success'] == true) {
          // Check if data array is not empty
          if (data['data'] is List && data['data'].isNotEmpty) {
            final productData = data['data'][0]; // Get first product from array
            
            // Based on the Postman response, the product ID is in the 'id' field
            if (productData['id'] != null) {
              return productData['id'].toString();
            }
            
            print("⚠️ Product data found but no id field");
          } else {
            print("ℹ️ No products found for barcode: $barcode");
            return null; // No products found
          }
        } else {
          print("❌ API returned success: false");
        }
      } else {
        print("❌ API returned error code: ${response.statusCode}");
        print("❌ Error response: ${response.body}");
      }
    } catch (e) {
      print("❌ Exception in getProductIdByBarcode: $e");
    }

    return null;
  }

  static Future<Map<String, dynamic>?> getProductDetails(String id) async {
    final String url = "${ApiConstants.baseUrl}/admin/products/$id";
    
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $adminToken',
        },
      );

      print("📡 Fetching product details from: $url");
      print("📥 Response (${response.statusCode}): ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        // Check if API call was successful
        if (data['success'] == true) {
          // Extract product data from the 'data' field
          if (data['data'] != null && data['data'] is Map<String, dynamic>) {
            return data['data']; // Return the product data
          } else {
            print("⚠️ Product data is null or not in expected format");
            return null;
          }
        } else {
          print("❌ API returned success: false");
          return null;
        }
      } else {
        print("❌ API returned error code: ${response.statusCode}");
        print("❌ Error response: ${response.body}");
        return null;
      }
    } catch (e) {
      print("❌ Exception in getProductDetails: $e");
      return null;
    }
  }

  static Future<bool> updateStock(String productId, int addedStock) async {
    final String url = "${ApiConstants.baseUrl}/admin/update-stock";
    
    try {
      final body = jsonEncode({
        'productId': productId,
        'stock': addedStock,
      });

      final response = await http.post(
        Uri.parse(url), 
        headers: headers, 
        body: body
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
}
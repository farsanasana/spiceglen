

// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:spiceglen_admin/global/Api/api.dart';
// import 'package:spiceglen_admin/qr/model/product_model.dart';

// class ProductDetailApiService {
//   static const Duration timeoutDuration = Duration(seconds: 30);

//   static Map<String, String> get _headers => {
//         "Content-Type": "application/json",
//         "Accept": "application/json",
//       };

//         static Future<Product?> getProduct(String barcode) async {
//     final String url = "${ApiConstants.baseUrl}${ApiConstants.barcodeFilter}";
//     print("📡 Requesting: $url");
//     print("🔍 Searching for barcode: $barcode");

//     try {
//       final response = await http
//           .post(
//             Uri.parse(url),
//             headers: _headers,
//             body: jsonEncode({"barcode": barcode}),
//           )
//           .timeout(timeoutDuration);

//       print("📥 Response: ${response.body}");

//       if (response.statusCode == 200) {
//         final json = jsonDecode(response.body);
        
//         // ✅ Handle the response structure properly
//         if (json["success"] == true && json["data"] != null) {
//           final dynamic data = json["data"];
          
//           // Check if data is an array
//           if (data is List && data.isNotEmpty) {
//             // Take the first product from the array
//             final Map<String, dynamic> productJson = data[0] as Map<String, dynamic>;
//             print("✅ Found product: ${productJson['title']}");
//             return Product.fromJson(productJson);
//           } 
//           // Check if data is already a single object
//           else if (data is Map<String, dynamic>) {
//             print("✅ Found product: ${data['title']}");
//             return Product.fromJson(data);
//           }
//           else {
//             print("⚠️ Data format unexpected: ${data.runtimeType}");
//             return null;
//           }
//         } else {
//           print("❌ API returned success: false or no data");
//           return null;
//         }
//       } else {
//         print("❌ API Error: Status ${response.statusCode}");
//         print("❌ Response: ${response.body}");
//         return null;
//       }
//     } catch (e) {
//       print("❌ Error in getProduct: $e");
//       return null;
//     }
//   }

//   // ✅ Get single product details by ID
//   static Future<Product?> getProductDetails(int productId) async {
//     final String url = "${ApiConstants.baseUrl}/admin/product-details";
//     print("📡 Requesting product details: $url");
//     print("🔍 Product ID: $productId");

//     try {
//       final response = await http
//           .post(
//             Uri.parse(url),
//             headers: _headers,
//             body: jsonEncode({"product_id": productId}),
//           )
//           .timeout(timeoutDuration);

//       print("📥 Product Details Response: ${response.body}");

//       if (response.statusCode == 200) {
//         final json = jsonDecode(response.body);

//         if (json["success"] == true && json["data"] != null) {
//           final dynamic data = json["data"];

//           if (data is List && data.isNotEmpty) {
//             return Product.fromJson(data[0] as Map<String, dynamic>);
//           } else if (data is Map) {
//             return Product.fromJson(data as Map<String, dynamic>);
//           }
//         }
//       }
//       return null;
//     } catch (e) {
//       print("❌ Error getting product details: $e");
//       return null;
//     }
//   }
// }
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:spiceglen_admin/global/Api/api.dart';
import 'package:spiceglen_admin/qr/model/product_model.dart';

class ProductDetailApiService {
  static Future<Product?> getProductDetails(int productId) async {
    try {
      final url = Uri.parse("${ApiConstants.baseUrl}/admin/barcode-filter");
      print("📡 Requesting: $url");

      final response = await http.post(
        url,
        body: {"barcode": productId.toString()},
      );

      print("📥 Response: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['success'] == true && data['data'] != null && data['data'].isNotEmpty) {
          return Product.fromJson(data['data'][0]);
        }
      }
      return null;
    } catch (e) {
      print("❌ Error in getProduct: $e");
      return null;
    }
  }
}

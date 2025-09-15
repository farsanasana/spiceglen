// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:spiceglen_admin/product/model/barcode_validation_result.dart';
// import 'package:spiceglen_admin/product/model/scan_history.dart';
// import 'package:spiceglen_admin/product/services/api_extension.dart';

// class ScannerApiService {
//   static const String baseUrl = 'https://your-api-endpoint.com';
  
//   // You can add your auth token here or pass it as parameter
//   static const String? authToken = null; // Replace with actual token
  
//   static Map<String, String> get headers {
//     Map<String, String> headers = {
//       'Content-Type': 'application/json',
//     };
    
//     if (authToken != null) {
//       headers['Authorization'] = 'Bearer $authToken';
//     }
    
//     return headers;
//   }

//   /// Validate barcode exists in database
//   static Future<bool> validateBarcode(String barcode) async {
    
//     try {
//       final response = await http.get(
//         Uri.parse('$baseUrl/products/validate-barcode/$barcode'),
//         headers: headers,
//       );

//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         return data['exists'] ?? false;
//       } else if (response.statusCode == 404) {
//         return false;
//       } else {
//         throw ApiException('Failed to validate barcode: ${response.statusCode}');
//       }
//     } catch (e) {
//       if (e is ApiException) {
//         rethrow;
//       }
//       throw NetworkException('Network error during barcode validation: $e');
//     }
//   }

//   /// Log scanned barcode for analytics
//   // static Future<void> logScanActivity(String barcode, {
//   //   String? userId,
//   //   DateTime? scannedAt,
//   // }) async {
//   //   try {
//   //     final response = await http.post(
//   //       Uri.parse('$baseUrl/scanner/log-scan'),
//   //       headers: headers,
//   //       body: json.encode({
//   //         'barcode': barcode,
//   //         'user_id': userId,
//   //         'scanned_at': (scannedAt ?? DateTime.now()).toIso8601String(),
//   //         'device_info': await _getDeviceInfo(),
//   //       }),
//   //     );

//   //     if (response.statusCode != 200 && response.statusCode != 201) {
//   //       print('Failed to log scan activity: ${response.statusCode}');
//   //     }
//   //   } catch (e) {
//   //     // Don't throw error for logging failures, just print
//   //     print('Error logging scan activity: $e');
//   //   }
//   // }

//   /// Get recent scan history


//   /// Check if barcode format is valid
//   static Future<BarcodeValidationResult> checkBarcodeFormat(String barcode) async {
//     try {
//       final response = await http.post(
//         Uri.parse('$baseUrl/scanner/validate-format'),
//         headers: headers,
//         body: json.encode({
//           'barcode': barcode,
//         }),
//       );

//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         return BarcodeValidationResult.fromJson(data);
//       } else {
//         throw ApiException('Failed to validate barcode format: ${response.statusCode}');
//       }
//     } catch (e) {
//       if (e is ApiException) {
//         rethrow;
//       }
//       throw NetworkException('Network error during format validation: $e');
//     }
//   }

//   /// Report invalid or problematic barcode
//   static Future<void> reportInvalidBarcode(String barcode, String reason) async {
//     try {
//       final response = await http.post(
//         Uri.parse('$baseUrl/scanner/report-invalid'),
//         headers: headers,
//         body: json.encode({
//           'barcode': barcode,
//           'reason': reason,
//           'reported_at': DateTime.now().toIso8601String(),
//         }),
//       );

//       if (response.statusCode != 200 && response.statusCode != 201) {
//         throw ApiException('Failed to report invalid barcode: ${response.statusCode}');
//       }
//     } catch (e) {
//       if (e is ApiException) {
//         rethrow;
//       }
//       throw NetworkException('Network error reporting barcode: $e');
//     }
//   }

//   /// Get device info for logging
//   // static Future<Map<String, dynamic>> _getDeviceInfo() async {
//   //   // You can use device_info_plus package for real device info
//   //   return {
//   //     'platform': 'mobile',
//   //     'app_version': '1.0.0', // Get from package_info_plus
//   //     'timestamp': DateTime.now().toIso8601String(),
//   //   };
//   // }
// }

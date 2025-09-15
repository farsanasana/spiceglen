// import 'package:get/get.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';
// import 'package:flutter/material.dart';
// import 'package:spiceglen_admin/product/model/scan_history.dart';
// import 'package:spiceglen_admin/product/services/api_extension.dart';
// import 'package:spiceglen_admin/product/services/scanner_apiservice.dart';



// class ScannerController extends GetxController {
//   final MobileScannerController scannerController = MobileScannerController();
  
//   var isScanning = true.obs;
//   var isValidating = false.obs;
//   var scanHistory = <ScanHistory>[].obs;
//   var lastScannedBarcode = ''.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     _loadScanHistory();
//   }

//   @override
//   void onClose() {
//     scannerController.dispose();
//     super.onClose();
//   }

//   /// Handle barcode detection
//   void onDetect(BarcodeCapture capture) async {
//     if (!isScanning.value) return;
    
//     final List<Barcode> barcodes = capture.barcodes;
//     for (final barcode in barcodes) {
//       if (barcode.rawValue != null) {
//         isScanning.value = false;
//         scannerController.stop();
        
//         await _processBarcodeDetection(barcode.rawValue!);
//         break;
//       }
//     }
//   }

//   /// Process detected barcode with validation
//   Future<void> _processBarcodeDetection(String barcode) async {
//     try {
//       isValidating.value = true;
//       lastScannedBarcode.value = barcode;

//       // Log scan activity
//       await ScannerApiService.logScanActivity(barcode);

//       // Validate barcode format first
//       final formatValidation = await ScannerApiService.checkBarcodeFormat(barcode);
      
//       if (!formatValidation.isValid) {
//         _showErrorDialog('Invalid Barcode Format', formatValidation.message);
//         await _logFailedScan(barcode, 'Invalid format: ${formatValidation.message}');
//         return;
//       }

//       // Validate if barcode exists in database
//       final exists = await ScannerApiService.validateBarcode(barcode);
      
//       if (!exists) {
//         _showBarcodeNotFoundDialog(barcode);
//         await _logFailedScan(barcode, 'Product not found');
//         return;
//       }

//       // If validation passes, navigate to product detail
//       Get.toNamed('/product', arguments: {
//         'barcode': barcode,
//       });

//       await _logSuccessfulScan(barcode);

//     } on BarcodeValidationException catch (e) {
//       _showErrorDialog('Validation Error', e.message);
//       await _logFailedScan(barcode, e.message);
//     } on ApiException catch (e) {
//       _showErrorDialog('API Error', 'Failed to validate barcode. Please try again.');
//       await _logFailedScan(barcode, e.message);
//     } on NetworkException catch (e) {
//       _showErrorDialog('Network Error', 'Please check your internet connection.');
//       await _logFailedScan(barcode, e.message);
//     } catch (e) {
//       _showErrorDialog('Unexpected Error', 'An unexpected error occurred.');
//       await _logFailedScan(barcode, e.toString());
//     } finally {
//       isValidating.value = false;
//       _resetScanning();
//     }
//   }

//   /// Stop scanning and go back
//   void stopScanning() {
//     isScanning.value = false;
//     scannerController.stop();
//     Get.back();
//   }

//   /// Resume scanning
//   void resumeScanning() {
//     isScanning.value = true;
//     scannerController.start();
//   }

//   /// Reset scanning state
//   void _resetScanning() {
//     Future.delayed(Duration(seconds: 2), () {
//       if (!Get.isDialogOpen!) {
//         resumeScanning();
//       }
//     });
//   }

//   /// Load scan history
//   Future<void> _loadScanHistory() async {
//     try {
//       final history = await ScannerApiService.getScanHistory(limit: 20);
//       scanHistory.assignAll(history);
//     } catch (e) {
//       print('Failed to load scan history: $e');
//     }
//   }

//   /// Log successful scan
//   Future<void> _logSuccessfulScan(String barcode) async {
//     final scanRecord = ScanHistory(
//       id: DateTime.now().millisecondsSinceEpoch.toString(),
//       barcode: barcode,
//       scannedAt: DateTime.now(),
//       wasSuccessful: true,
//     );
//     scanHistory.insert(0, scanRecord);
//   }

//   /// Log failed scan
//   Future<void> _logFailedScan(String barcode, String reason) async {
//     final scanRecord = ScanHistory(
//       id: DateTime.now().millisecondsSinceEpoch.toString(),
//       barcode: barcode,
//       scannedAt: DateTime.now(),
//       wasSuccessful: false,
//       errorReason: reason,
//     );
//     scanHistory.insert(0, scanRecord);
//   }

//   /// Show error dialog
//   void _showErrorDialog(String title, String message) {
//     Get.dialog(
//       AlertDialog(
//         title: Text(title),
//         content: Text(message),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Get.back();
//               resumeScanning();
//             },
//             child: Text('Try Again'),
//           ),
//           TextButton(
//             onPressed: () {
//               Get.back();
//               stopScanning();
//             },
//             child: Text('Cancel'),
//           ),
//         ],
//       ),
//     );
//   }

//   /// Show barcode not found dialog with options
//   void _showBarcodeNotFoundDialog(String barcode) {
//     Get.dialog(
//       AlertDialog(
//         title: Text('Product Not Found'),
//         content: Text('No product found with barcode: $barcode'),
//         actions: [
//           TextButton(
//             onPressed: () async {
//               Get.back();
//               await ScannerApiService.reportInvalidBarcode(barcode, 'Product not found');
//               resumeScanning();
//             },
//             child: Text('Report Issue'),
//           ),
//           TextButton(
//             onPressed: () {
//               Get.back();
//               resumeScanning();
//             },
//             child: Text('Try Again'),
//           ),
//           TextButton(
//             onPressed: () {
//               Get.back();
//               stopScanning();
//             },
//             child: Text('Cancel'),
//           ),
//         ],
//       ),
//     );
//   }

//   /// Toggle flashlight
//   void toggleFlashlight() {
//     scannerController.toggleTorch();
//   }

//   /// Switch camera
//   void switchCamera() {
//     scannerController.switchCamera();
//   }

//   /// Clear scan history
//   void clearScanHistory() {
//     scanHistory.clear();
//   }

//   /// Get scan statistics
//   Map<String, int> getScanStatistics() {
//     final successful = scanHistory.where((scan) => scan.wasSuccessful).length;
//     final failed = scanHistory.where((scan) => !scan.wasSuccessful).length;
    
//     return {
//       'total': scanHistory.length,
//       'successful': successful,
//       'failed': failed,
//     };
//   }
// }
// import 'package:get/get.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';
// import 'package:flutter/material.dart';
// import 'package:spiceglen_admin/qr/services/QR_services.dart';
// import 'package:spiceglen_admin/qr/services/api_service_productdetail_screen.dart';
// import 'package:spiceglen_admin/qr/views/product_detail_screen.dart';

// class QRController extends GetxController {
//   late MobileScannerController mobileScannerController;

//   // Observable variables
//   final _isFlashOn = false.obs;
//   final _hasScanned = false.obs;
//   final _isProcessing = false.obs;
//   final _scannedData = ''.obs;

//   // Getters
//   bool get isFlashOn => _isFlashOn.value;
//   bool get hasScanned => _hasScanned.value;
//   bool get isProcessing => _isProcessing.value;
//   String get scannedData => _scannedData.value;

//   @override
//   void onInit() {
//     super.onInit();
//     _initializeScanner();
//   }

//   @override
//   void onClose() {
//     mobileScannerController.dispose();
//     super.onClose();
//   }

//   void _initializeScanner() {
//     mobileScannerController = MobileScannerController(
//       detectionSpeed: DetectionSpeed.normal,
//       facing: CameraFacing.back,
//       torchEnabled: false,
//     );
//   }
  

//   Handle barcode detection
//   void onBarcodeDetect(BarcodeCapture capture) {
//     if (_hasScanned.value || _isProcessing.value) return;

//     final List<Barcode> barcodes = capture.barcodes;
//     if (barcodes.isNotEmpty) {
//       final barcode = barcodes.first;
//       if (barcode.rawValue != null && barcode.rawValue!.isNotEmpty) {
//         _hasScanned.value = true;
//         _scannedData.value = barcode.rawValue!;
//         processScannedData(barcode.rawValue!);

//         // Reset scanning after 5 sec
//         Future.delayed(const Duration(seconds: 5), resetScanner);
//       }
//     }
//   }

//   //Process scanned data - FIXED VERSION
//   Future<void> processScannedData(String data) async {
//     if (_isProcessing.value) return;
//     _isProcessing.value = true;

//     try {
//       print('🔍 Processing QR Code: $data');

//       // Method 1: Try to extract product ID from QR data
//       final int? productId = QRService.extractProductId(data);
      
//       if (productId != null) {
//         print('📋 Extracted Product ID: $productId');
//         _showSnackbar("Processing", "Loading product details...", Colors.blue, isLoading: true);

//         // ✅ Use the extracted product ID to get product
//         final product = await ProductDetailApiService.getProduct(productId.toString());

//         if (product != null) {
//           print('✅ Product found: ${product.name}');
//           Get.to(
//             () => ProductDetailScreen(),
//             arguments: product,
//             transition: Transition.cupertino,
//             duration: const Duration(milliseconds: 300),
//           );
//         } else {
//           print('❌ Product not found for ID: $productId');
//           _showSnackbar("Error", "Product not found for ID: $productId", Colors.red);
//         }
//       } else {
//         // Method 2: If no product ID extracted, try using raw data as barcode
//         print('🔍 No Product ID found, trying raw data as barcode: $data');
//         _showSnackbar("Processing", "Searching by barcode...", Colors.blue, isLoading: true);

//         final product = await ProductDetailApiService.getProduct(data);

//         if (product != null) {
//           print('✅ Product found by barcode: ${product.name}');
//           Get.to(
//             () => ProductDetailScreen(),
//             arguments: product,
//             transition: Transition.cupertino,
//             duration: const Duration(milliseconds: 300),
//           );
//         } else {
//           print('❌ Invalid QR Code format: $data');
//           _showSnackbar(
//             "Invalid QR Code", 
//             "This QR code does not contain valid product information.\nScanned: $data", 
//             Colors.orange
//           );
//         }
//       }
//     } catch (e) {
//       print('❌ Error processing QR: $e');
//       _showSnackbar("Error", "Failed to process QR: $e", Colors.red);
//     } finally {
//       Future.delayed(const Duration(seconds: 2), () {
//         _isProcessing.value = false;
//       });
//     }
//   }

//   // Flash toggle
//   Future<void> toggleFlash() async {
//     try {
//       await mobileScannerController.toggleTorch();
//       _isFlashOn.value = !_isFlashOn.value;
//     } catch (e) {
//       _showSnackbar("Error", "Failed to toggle flash", Colors.red);
//     }
//   }

//   void startScanning() {
//     resetScanner();
//     mobileScannerController.start();
//   }

//   void stopScanning() {
//     mobileScannerController.stop();
//   }

//   void resetScanner() {
//     _hasScanned.value = false;
//     _isProcessing.value = false;
//     _scannedData.value = '';
//   }

//   void _showSnackbar(String title, String message, Color color, {bool isLoading = false}) {
//     Get.snackbar(
//       title,
//       message,
//       snackPosition: SnackPosition.TOP,
//       duration: Duration(seconds: isLoading ? 2 : 4),
//       backgroundColor: color.withOpacity(0.1),
//       colorText: color,
//       icon: isLoading
//           ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
//           : null,
//       margin: const EdgeInsets.all(16),
//       borderRadius: 8,
//     );
//   }
// }
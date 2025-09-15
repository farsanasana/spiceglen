// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:mobile_scanner/mobile_scanner.dart';
// // import 'package:spiceglen_admin/qr/controller/qr_controller.dart';
// // import 'package:spiceglen_admin/qr/views/widget/qr_scanner_overlay.dart';

// // class QRScannerScreen extends StatelessWidget {
// //   const QRScannerScreen({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     final qrController = Get.put(QRController());

// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       appBar: AppBar(
// //         backgroundColor: Colors.transparent,
// //         elevation: 0,
// //         title: const Text(
// //           "Scan Product QR Code",
// //           style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
// //         ),
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
// //           onPressed: () => Get.back(),
// //         ),
// //         actions: [
// //           Obx(() => IconButton(
// //             icon: Icon(
// //               qrController.isFlashOn ? Icons.flash_on : Icons.flash_off,
// //               color: Colors.white,
// //             ),
// //             onPressed: qrController.toggleFlash,
// //           )),
// //           IconButton(
// //             icon: const Icon(Icons.refresh, color: Colors.white),
// //             onPressed: qrController.resetScanner,
// //           ),
// //         ],
// //       ),
// //       body: Column(
// //         children: [
// //           Expanded(
// //             flex: 4,
// //             child: Stack(
// //               children: [
// //                 // Camera scanner
// //                 Obx(() => qrController.isProcessing
// //                     ? Container(
// //                         color: Colors.black,
// //                         child: const Center(
// //                           child: CircularProgressIndicator(color: Colors.white),
// //                         ),
// //                       )
// //                     : MobileScanner(
// //                         controller: qrController.mobileScannerController,
// //                         onDetect: qrController.onBarcodeDetect,
// //                       ),
// //                 ),
                
// //                 // Scanner overlay
// //                 QRScannerOverlay(
// //                   borderColor: Colors.green,
// //                   cutOutSize: MediaQuery.of(context).size.width * 0.7,
// //                 ),
                
// //                 // Processing overlay
// //                 Obx(() => qrController.isProcessing
// //                     ? Container(
// //                         color: Colors.black.withOpacity(0.7),
// //                         child: Center(
// //                           child: Container(
// //                             padding: const EdgeInsets.all(24),
// //                             decoration: BoxDecoration(
// //                               color: Colors.white,
// //                               borderRadius: BorderRadius.circular(12),
// //                             ),
// //                             child: Column(
// //                               mainAxisSize: MainAxisSize.min,
// //                               children: const [
// //                                 CircularProgressIndicator(),
// //                                 SizedBox(height: 16),
// //                                 Text(
// //                                   'Loading Product...',
// //                                   style: TextStyle(
// //                                     fontSize: 16,
// //                                     fontWeight: FontWeight.w600,
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                         ),
// //                       )
// //                     : const SizedBox.shrink(),
// //                 ),
// //               ],
// //             ),
// //           ),
          
// //           // Bottom information section
// //           Expanded(
// //             flex: 1,
// //             child: Container(
// //               width: double.infinity,
// //               padding: const EdgeInsets.all(20),
// //               child: Column(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   Obx(() => Text(
// //                     qrController.isProcessing
// //                         ? "Processing QR Code..."
// //                         : qrController.hasScanned
// //                             ? "QR Code Detected!"
// //                             : "Point camera at QR code",
// //                     style: const TextStyle(
// //                       color: Colors.white,
// //                       fontSize: 18,
// //                       fontWeight: FontWeight.w500,
// //                     ),
// //                     textAlign: TextAlign.center,
// //                   )),
                  
// //                   const SizedBox(height: 12),
                  
// //                   // Scanned data display
// //                   Obx(() => qrController.scannedData.isNotEmpty
// //                       ? Container(
// //                           padding: const EdgeInsets.symmetric(
// //                             horizontal: 16,
// //                             vertical: 8,
// //                           ),
// //                           decoration: BoxDecoration(
// //                             color: Colors.white.withOpacity(0.1),
// //                             borderRadius: BorderRadius.circular(8),
// //                           ),
// //                           child: Text(
// //                             'Scanned: ${qrController.scannedData.length > 50 ? qrController.scannedData.substring(0, 50) + "..." : qrController.scannedData}',
// //                             style: const TextStyle(
// //                               color: Colors.white70,
// //                               fontSize: 12,
// //                             ),
// //                             textAlign: TextAlign.center,
// //                             maxLines: 2,
// //                             overflow: TextOverflow.ellipsis,
// //                           ),
// //                         )
// //                       : const SizedBox.shrink(),
// //                   ),
                  
// //                   const SizedBox(height: 8),
                  
// //                   // Instructions
// //                   Text(
// //                     'Supported formats: Product ID, URL, JSON',
// //                     style: TextStyle(
// //                       color: Colors.white.withOpacity(0.6),
// //                       fontSize: 12,
// //                     ),
// //                     textAlign: TextAlign.center,
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';
// import 'package:spiceglen_admin/qr/controller/qr_controller.dart';
// import 'package:spiceglen_admin/qr/views/widget/QRoverkay.dart';

// class QRScannerScreen extends StatelessWidget {
//   const QRScannerScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final qrController = Get.put(QRController());

//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: const Text(
//           "Scan Product QR Code",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
//           onPressed: () => Get.back(),
//         ),
//         actions: [
//           Obx(() => IconButton(
//             icon: Icon(
//               qrController.isFlashOn ? Icons.flash_on : Icons.flash_off,
//               color: Colors.white,
//             ),
//             onPressed: qrController.toggleFlash,
//           )),
//           IconButton(
//             icon: const Icon(Icons.refresh, color: Colors.white),
//             onPressed: qrController.resetScanner,
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             flex: 4,
//             child: Stack(
//               children: [
//                 // Camera scanner
//                 Obx(() => qrController.isProcessing
//                     ? Container(
//                         color: Colors.black,
//                         child: const Center(
//                           child: CircularProgressIndicator(color: Colors.white),
//                         ),
//                       )
//                     : MobileScanner(
//                         controller: qrController.mobileScannerController,
//                         onDetect: qrController.onBarcodeDetect,
//                       ),
//                 ),
                
//                 // Scanner overlay
//                 QRScannerOverlay(
//                   borderColor: Colors.green,
//                   cutOutSize: MediaQuery.of(context).size.width * 0.7,
//                 ),
                
//                 // Processing overlay
//                 Obx(() => qrController.isProcessing
//                     ? Container(
//                         color: Colors.black.withOpacity(0.7),
//                         child: Center(
//                           child: Container(
//                             padding: const EdgeInsets.all(24),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: Column(
//                               mainAxisSize: MainAxisSize.min,
//                               children: const [
//                                 CircularProgressIndicator(),
//                                 SizedBox(height: 16),
//                                 Text(
//                                   'Loading Product...',
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       )
//                     : const SizedBox.shrink(),
//                 ),
//               ],
//             ),
//           ),
          
//           // Bottom information section
//           Expanded(
//             flex: 1,
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Obx(() => Text(
//                     qrController.isProcessing
//                         ? "Processing QR Code..."
//                         : qrController.hasScanned
//                             ? "QR Code Detected!"
//                             : "Point camera at QR code",
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w500,
//                     ),
//                     textAlign: TextAlign.center,
//                   )),
                  
//                   const SizedBox(height: 12),
                  
//                   // Scanned data display
//                   Obx(() => qrController.scannedData.isNotEmpty
//                       ? Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 8,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.white.withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: Text(
//                             'Scanned: ${qrController.scannedData.length > 50 ? qrController.scannedData.substring(0, 50) + "..." : qrController.scannedData}',
//                             style: const TextStyle(
//                               color: Colors.white70,
//                               fontSize: 12,
//                             ),
//                             textAlign: TextAlign.center,
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         )
//                       : const SizedBox.shrink(),
//                   ),
                  
//                   const SizedBox(height: 8),
                  
//                   // Instructions
//                   Text(
//                     'Supported formats: Product ID, URL, JSON',
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.6),
//                       fontSize: 12,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
  
// }

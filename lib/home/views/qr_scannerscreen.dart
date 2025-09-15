// import 'package:flutter/material.dart';
// import 'package:qr_code_scanner/qr_code_scanner.dart';

// class QRScannerScreen extends StatefulWidget {
//   @override
//   State<QRScannerScreen> createState() => _QRScannerScreenState();
// }

// class _QRScannerScreenState extends State<QRScannerScreen> {
//   final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
//   QRViewController? controller;
//   String? scannedData;
//   bool isFlashOn = false;
//   bool hasScanned = false; // Prevent multiple scans

//   @override
//   void reassemble() {
//     super.reassemble();
//     if (controller != null) {
//       controller!.pauseCamera();
//       controller!.resumeCamera();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Scan Product QR Code',
//           style: TextStyle(color: Colors.white),
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(
//               isFlashOn ? Icons.flash_on : Icons.flash_off,
//               color: Colors.white,
//             ),
//             onPressed: () async {
//               await controller?.toggleFlash();
//               setState(() {
//                 isFlashOn = !isFlashOn;
//               });
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             flex: 4,
//             child: Stack(
//               children: [
//                 QRView(
//                   key: qrKey,
//                   onQRViewCreated: _onQRViewCreated,
//                   overlay: QrScannerOverlayShape(
//                     borderColor: Colors.green,
//                     borderRadius: 10,
//                     borderLength: 30,
//                     borderWidth: 10,
//                     cutOutSize: MediaQuery.of(context).size.width * 0.7,
//                   ),
//                   onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
//                 ),
//                 // Corner indicators
//                 Center(
//                   child: Container(
//                     width: MediaQuery.of(context).size.width * 0.7,
//                     height: MediaQuery.of(context).size.width * 0.7,
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: Colors.green,
//                         width: 2,
//                       ),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                 ),
//                 // Scanning line animation (optional)
//                 if (!hasScanned)
//                   Center(
//                     child: Container(
//                       width: MediaQuery.of(context).size.width * 0.7,
//                       height: MediaQuery.of(context).size.width * 0.7,
//                       child: CustomPaint(
//                         painter: ScannerLinePainter(),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//           Expanded(
//             flex: 1,
//             child: Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(20),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.qr_code_scanner,
//                     color: Colors.white,
//                     size: 50,
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     hasScanned ? 'Processing...' : 'Point camera at QR code',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   SizedBox(height: 5),
//                   Text(
//                     hasScanned 
//                         ? 'Please wait while we process the code'
//                         : 'QR code will be automatically scanned',
//                     style: TextStyle(
//                       color: Colors.grey[400],
//                       fontSize: 14,
//                     ),
//                   ),
//                   if (scannedData != null && !hasScanned) ...[
//                     SizedBox(height: 15),
//                     Container(
//                       padding: EdgeInsets.all(10),
//                       decoration: BoxDecoration(
//                         color: Colors.green.withOpacity(0.2),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Text(
//                         'Scanned: $scannedData',
//                         style: TextStyle(
//                           color: Colors.green,
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _onQRViewCreated(QRViewController controller) {
//     this.controller = controller;
//     controller.scannedDataStream.listen((scanData) {
//       if (!hasScanned && scanData.code != null) {
//         setState(() {
//           scannedData = scanData.code;
//           hasScanned = true;
//         });
        
//         // Handle the scanned QR code
//         _handleScannedData(scanData.code);
//       }
//     });
//   }

//   void _handleScannedData(String? data) {
//     if (data != null && !hasScanned) {
//       setState(() {
//         hasScanned = true;
//       });
      
//       // Pause the camera to prevent multiple scans
//       controller?.pauseCamera();
      
//       // Add a small delay for better UX
//       Future.delayed(Duration(milliseconds: 500), () {
//         // Show success dialog
//         showDialog(
//           context: context,
//           barrierDismissible: false,
//           builder: (BuildContext context) {
//             return AlertDialog(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(15),
//               ),
//               title: Row(
//                 children: [
//                   Icon(Icons.check_circle, color: Colors.green, size: 30),
//                   SizedBox(width: 10),
//                   Text('Product Found'),
//                 ],
//               ),
//               content: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'QR Code Data:',
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 5),
//                   Container(
//                     padding: EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       color: Colors.grey[100],
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Text(
//                       data,
//                       style: TextStyle(
//                         fontFamily: 'monospace',
//                         fontSize: 12,
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 15),
//                   Text(
//                     'Loading product details...',
//                     style: TextStyle(color: Colors.grey[600]),
//                   ),
//                 ],
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () {
//                     Navigator.pop(context); // Close dialog
//                     setState(() {
//                       hasScanned = false;
//                     });
//                     controller?.resumeCamera(); // Resume scanning
//                   },
//                   child: Text('Scan Again'),
//                 ),
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.pop(context); // Close dialog
//                     Navigator.pop(context, data); // Return to dashboard with scanned data
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     foregroundColor: Colors.white,
//                   ),
//                   child: Text('Continue'),
//                 ),
//               ],
//             );
//           },
//         );
//       });
//     }
//   }

//   void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
//     if (!p) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Camera permission denied'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }

//   @override
//   void dispose() {
//     controller?.dispose();
//     super.dispose();
//   }
// }

// // Custom painter for scanning line animation
// class ScannerLinePainter extends CustomPaint {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.green
//       ..strokeWidth = 2.0
//       ..style = PaintingStyle.stroke;

//     // Draw scanning line (you can animate this)
//     final y = size.height * 0.3; // Position of the line
//     canvas.drawLine(
//       Offset(20, y),
//       Offset(size.width - 20, y),
//       paint,
//     );
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }
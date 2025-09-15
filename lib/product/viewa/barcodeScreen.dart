import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:spiceglen_admin/product/controoler/product_controller.dart'; // also fix typo in folder name: "controoler" → "controller"

class QRScannerPage extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());

  QRScannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Product')),
      body: MobileScanner(
        onDetect: (barcodeCapture) {
          // Pick the first detected barcode
          final List<Barcode> barcodes = barcodeCapture.barcodes;
          if (barcodes.isNotEmpty) {
            final String? code = barcodes.first.rawValue;
            if (code != null) {
              controller.scanBarcodeAndLoadProduct(code);
            } else {
              Get.snackbar('Error', 'Invalid QR/Barcode scanned.');
            }
          }
        },
      ),
    );
  }
}

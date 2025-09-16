


import 'dart:developer';

import 'package:get/get.dart';
import 'package:spiceglen_admin/product/services/api_services_product.dart';


class ProductController extends GetxController {
  var isLoading = false.obs;
  var productDetails = <String, dynamic>{}.obs;

  Future<void> scanBarcodeAndLoadProduct(String barcode) async {
    isLoading(true);
    try {
      log("🔎 Scanned barcode: '$barcode'");

      // Get complete product data directly from barcode filter
      final productData = await ProductService.getProductByBarcode(barcode.trim());

      log("📦 Product data returned from service: $productData");
      log("📦 Product data type: ${productData.runtimeType}");

      if (productData != null) {
        log("📦 Product data is not null, checking if empty...");
        log("📦 Product data keys: ${productData.keys}");
        log("📦 Product data length: ${productData.length}");

        if (productData.isNotEmpty) {
          productDetails.value = Map<String, dynamic>.from(productData);
          log("✅ Navigating to product detail page");
          Get.toNamed('/productDetail');
        } else {
          log("⚠️ Product data is empty");
          Get.snackbar(
            'Error', 
            'Product data is empty',
            duration: Duration(seconds: 3),
          );
        }
      } else {
        log("⚠️ Product data is null");
        Get.snackbar(
          'Error', 
          'Product not found with this barcode.',
          duration: Duration(seconds: 3),
        );
      }
    } catch (e) {
      log("❌ Error while scanning: $e");
      Get.snackbar(
        'Error', 
        'Failed to scan barcode: ${e.toString()}',
        duration: Duration(seconds: 4),
      );
    } finally {
      isLoading(false);
    }
  }

  // Future<void> updateStock(int addedStock) async {
  //   // Use safe null-aware access instead of null check operator
  //   final productId = productDetails.value['id']?.toString();
    
  //   if (productId == null || productId.isEmpty) {
  //     Get.snackbar('Error', 'No product selected');
  //     return;
  //   }
    
  //   try {
  //     print("🔄 Updating stock for product ID: $productId with +$addedStock");

  //     final success = await ProductService.updateStock(productId, addedStock);

  //     print("✅ Stock update success: $success");

  //     if (success) {
  //       Get.snackbar('Success', 'Stock updated successfully.');
  //       // Update local product data with safe null handling
  //       final currentStock = productDetails.value['stock'];
  //       if (currentStock != null) {
  //         productDetails.value = {
  //           ...productDetails.value,
  //           'stock': (currentStock as int) + addedStock
  //         };
  //       }
  //     } else {
  //       Get.snackbar('Error', 'Stock update failed. Please try again.');
  //     }
  //   } catch (e) {
  //     print("❌ Error while updating stock: $e");
  //     Get.snackbar(
  //       'Error', 
  //       'Failed to update stock: ${e.toString()}',
  //       duration: Duration(seconds: 4),
  //     );
  //   }
  // }

Future<void> updateStockAndExpiry(int addedStock, String expiryDate) async {
  final productId = productDetails['id']?.toString();

  if (productId == null || productId.isEmpty) {
    Get.snackbar('Error', 'No product selected');
    return;
  }

  try {
    print("🔄 Updating stock & expiry for product ID: $productId");

    final stockSuccess = await ProductService.updateStock(productId, addedStock);
    final expirySuccess = await ProductService.updateExpiry(productId, expiryDate);

    if (stockSuccess && expirySuccess) {
      Get.snackbar('Success', 'Stock & expiry updated successfully.');

      final currentStock = productDetails['stock'] ?? 0;
      productDetails.assignAll({
        ...productDetails,
        'stock': (currentStock as int) + addedStock,
        'expiry_date': expiryDate,
      });
    } else {
      Get.snackbar('Error', 'Failed to update stock or expiry. Please try again.');
    }
  } catch (e) {
    print("❌ Error while updating stock & expiry: $e");
    Get.snackbar(
      'Error',
      'Failed to update: ${e.toString()}',
      duration: Duration(seconds: 4),
    );
  }
}



}
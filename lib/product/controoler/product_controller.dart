// import 'dart:developer';

// import 'package:get/get.dart';
// import 'package:spiceglen_admin/product/services/api_services_product.dart';

// class ProductController extends GetxController {
//   var isLoading = false.obs;
//   var productDetails = {}.obs;

//   Future<void> scanBarcodeAndLoadProduct(String barcode) async {
//     isLoading(true);
//     try {
//       print("🔎 Scanned barcode: '$barcode'"); // Debug print

//       final productId =
//           await ProductService.getProductIdByBarcode(barcode.trim());

//       print("📦 Product ID returned from service: $productId"); // Debug print

//       if (productId != null) {
//         await fetchProductDetails(productId);
//       } else {
//         Get.snackbar('Error', 'Product not found with this barcode.');
//       }
//     } catch (e) {
//       print("❌ Error while scanning: $e"); // Debug print
//       Get.snackbar('Error', 'Failed: $e');
//     } finally {
//       isLoading(false);
//     }
//   }
// Future<void> fetchProductDetails(String id) async {
//   try {
//     log("📥 Fetching product details for ID: $id");

//     final details = await ProductService.getProductDetails(id);

//     print("✅ Product details response: $details");

//     if (details != null && details.isNotEmpty) {
//       productDetails.value = details;
//       Get.toNamed('/product-detail');
//     } else {
//       log("❌ Product details is null or empty");
//       Get.snackbar(
//         'Error', 
//         'Unable to fetch product details. Please try again.',
//         duration: Duration(seconds: 3),
//       );
//     }
//   } catch (e) {
//     log("❌ Error while fetching product details: $e");
//     Get.snackbar(
//       'Error', 
//       'Failed to load product details: ${e.toString()}',
//       duration: Duration(seconds: 4),
//     );
//   }
// }
//   // Future<void> fetchProductDetails(String id) async {
//   //   try {
//   //     print("📥 Fetching product details for ID: $id"); // Debug print

//   //     final details = await ProductService.getProductDetails(id);

//   //     print("✅ Product details response: $details"); // Debug print

//   //     if (details != null) {
//   //       productDetails.value = details;
//   //       Get.toNamed('/product-detail');
//   //     } else {
//   //       Get.snackbar('Error', 'Unable to fetch product details.');
//   //     }
//   //   } catch (e) {
//   //     print("❌ Error while fetching product details: $e"); // Debug print
//   //     Get.snackbar('Error', 'Failed: $e');
//   //   }
//   // }

//   Future<void> updateStock(int addedStock) async {
//     final productId = productDetails['id'].toString();
//     try {
//       print("🔄 Updating stock for product ID: $productId with +$addedStock"); // Debug print

//       final success =
//           await ProductService.updateStock(productId, addedStock);

//       print("✅ Stock update success: $success"); // Debug print

//       if (success) {
//         Get.snackbar('Success', 'Stock updated.');
//         await fetchProductDetails(productId);
//       } else {
//         Get.snackbar('Error', 'Stock update failed.');
//       }
//     } catch (e) {
//       print("❌ Error while updating stock: $e"); // Debug print
//       Get.snackbar('Error', 'Failed: $e');
//     }
//   }
// }




import 'dart:developer';

import 'package:get/get.dart';
import 'package:spiceglen_admin/product/services/api_services_product.dart';

class ProductController extends GetxController {
  var isLoading = false.obs;
  var productDetails = {}.obs;

  Future<void> scanBarcodeAndLoadProduct(String barcode) async {
    isLoading(true);
    try {
      print("🔎 Scanned barcode: '$barcode'");

      final productId = await ProductService.getProductIdByBarcode(barcode.trim());

      print("📦 Product ID returned from service: $productId");

      if (productId != null) {
        await fetchProductDetails(productId);
      } else {
        Get.snackbar(
          'Error', 
          'Product not found with this barcode.',
          duration: Duration(seconds: 3),
        );
      }
    } catch (e) {
      print("❌ Error while scanning: $e");
      Get.snackbar(
        'Error', 
        'Failed to scan barcode: ${e.toString()}',
        duration: Duration(seconds: 4),
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchProductDetails(String id) async {
    try {
      log("📥 Fetching product details for ID: $id");

      final details = await ProductService.getProductDetails(id);

      print("✅ Product details response: $details");

      if (details != null && details.isNotEmpty) {
        productDetails.value = details;
        Get.toNamed('/product-detail');
      } else {
        log("❌ Product details is null or empty");
        Get.snackbar(
          'Error', 
          'Unable to fetch product details. Please try again.',
          duration: Duration(seconds: 3),
        );
      }
    } catch (e) {
      log("❌ Error while fetching product details: $e");
      Get.snackbar(
        'Error', 
        'Failed to load product details: ${e.toString()}',
        duration: Duration(seconds: 4),
      );
    }
  }

  Future<void> updateStock(int addedStock) async {
    final productId = productDetails['id'].toString();
    
    if (productId.isEmpty) {
      Get.snackbar('Error', 'No product selected');
      return;
    }
    
    try {
      print("🔄 Updating stock for product ID: $productId with +$addedStock");

      final success = await ProductService.updateStock(productId, addedStock);

      print("✅ Stock update success: $success");

      if (success) {
        Get.snackbar('Success', 'Stock updated successfully.');
        await fetchProductDetails(productId); // Refresh the product details
      } else {
        Get.snackbar('Error', 'Stock update failed. Please try again.');
      }
    } catch (e) {
      print("❌ Error while updating stock: $e");
      Get.snackbar(
        'Error', 
        'Failed to update stock: ${e.toString()}',
        duration: Duration(seconds: 4),
      );
    }
  }
}
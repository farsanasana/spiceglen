// // import 'package:get/get.dart';
// // import 'package:spiceglen_admin/qr/model/product_model.dart';
// // import 'package:spiceglen_admin/qr/services/api_service_productdetail_screen.dart';

// // class ProductDetailController extends GetxController {
// //   final Rx<Product?> _product = Rx<Product?>(null);
// //   final RxBool _isLoading = false.obs;
// //   final RxBool _isUpdating = false.obs;

// //   Product? get product => _product.value;
// //   bool get isLoading => _isLoading.value;
// //   bool get isUpdating => _isUpdating.value;

// //   @override
// //   void onInit() {
// //     super.onInit();
    
// //     // ✅ Get the product from arguments instead of hardcoding
// //     final Product? argumentProduct = Get.arguments as Product?;
// //     if (argumentProduct != null) {
// //       _product.value = argumentProduct;
// //       print('📦 Product loaded from arguments: ${argumentProduct.name}');
// //     } else {
// //       print('⚠️ No product provided in arguments');
// //       Get.snackbar("Error", "No product data provided");
// //     }
// //   }
// // Future<void> fetchProductDetail(int productId) async {
// //     _isLoading.value = true;
// //     try {
// //       final result = await ProductDetailApiService.getProductDetails(productId);
// //       if (result != null) {
// //         _product.value = result;
// //         print("✅ Product loaded: ${result.name}");
// //       } else {
// //         Get.snackbar("Error", "Failed to load product details");
// //       }
// //     } catch (e) {
// //       print("❌ Error: $e");
// //       Get.snackbar("Error", "Something went wrong: $e");
// //     } finally {
// //       _isLoading.value = false;
// //     }
// //   }
// // }
// //   Future<void> refreshProduct({String? barcode}) async {
// //     // Use existing product's barcode if no barcode provided
// //     final String productBarcode = barcode ?? product?.barcode ?? '';
    
// //     if (productBarcode.isEmpty) {
// //       Get.snackbar("Error", "No barcode available to refresh product");
// //       return;
// //     }

// //     _isLoading.value = true;
// //     try {
// //       print('🔄 Refreshing product with barcode: $productBarcode');
// //       final result = await ApiService.getProduct(productBarcode);
// //       if (result != null) {
// //         _product.value = result;
// //         print('✅ Product refreshed: ${result.name}');
// //       } else {
// //         Get.snackbar("Error", "Failed to refresh product data");
// //       }
// //     } catch (e) {
// //       print('❌ Error refreshing product: $e');
// //       Get.snackbar("Error", "Failed to load product: $e");
// //     } finally {
// //       _isLoading.value = false;
// //     }
// //   }

// //   Future<void> addStock(int qty) async {
// //     if (product == null) {
// //       Get.snackbar("Error", "No product selected");
// //       return;
// //     }
    
// //     _isUpdating.value = true;
// //     try {
// //       print('📦 Adding $qty stock to product ID: ${product!.id}');
// //       final success = await ApiService.addStock(product!.id, qty);
      
// //       if (success) {
// //         Get.snackbar("Success", "Stock added successfully");
// //         // Refresh the product to get updated stock count
// //         await refreshProduct();
// //       } else {
// //         Get.snackbar("Error", "Failed to add stock");
// //       }
// //     } catch (e) {
// //       print('❌ Error adding stock: $e');
// //       Get.snackbar("Error", "Failed to add stock: $e");
// //     } finally {
// //       _isUpdating.value = false;
// //     }
// //   }

// //   Future<void> updateStock(int newQty) async {
// //     if (product == null) {
// //       Get.snackbar("Error", "No product selected");
// //       return;
// //     }
    
// //     _isUpdating.value = true;
// //     try {
// //       print('📝 Updating stock to $newQty for product ID: ${product!.id}');
// //       final success = await ApiService.updateStock(product!.id, newQty);
      
// //       if (success) {
// //         Get.snackbar("Success", "Stock updated successfully");
// //         // Refresh the product to get updated stock count
// //         await refreshProduct();
// //       } else {
// //         Get.snackbar("Error", "Failed to update stock");
// //       }
// //     } catch (e) {
// //       print('❌ Error updating stock: $e');
// //       Get.snackbar("Error", "Failed to update stock: $e");
// //     } finally {
// //       _isUpdating.value = false;
// //     }
// //   }
// // }
// // import 'package:get/get.dart';
// // import 'package:spiceglen_admin/qr/model/product_model.dart';
// // import 'package:spiceglen_admin/qr/services/api_service_productdetail_screen.dart';


// // class ProductDetailController extends GetxController {
// //   final Rx<Product?> _product = Rx<Product?>(null);
// //   final RxBool _isLoading = false.obs;

// //   Product? get product => _product.value;
// //   bool get isLoading => _isLoading.value;

// //   @override
// //   void onInit() {av
// //     super.onInit();

// //     // ✅ Get product ID from arguments
// //     final int? productId = Get.arguments as int?;
// //     if (productId != null) {
// //       fetchProductDetail(productId);
// //     } else {
// //       Get.snackbar("Error", "No product ID provided");
// //     }
// //   }

// //   Future<void> fetchProductDetail(int productId) async {
// //     _isLoading.value = true;
// //     try {
// //       final result = await ProductDetailApiService.getProductDetails(productId);
// //       if (result != null) {
// //         _product.value = result;
// //         print("✅ Product loaded: ${result.name}");
// //       } else {
// //         Get.snackbar("Error", "Failed to load product details");
// //       }
// //     } catch (e) {
// //       print("❌ Error: $e");
// //       Get.snackbar("Error", "Something went wrong: $e");
// //     } finally {
// //       _isLoading.value = false;
// //     }
// //   }
// // }
// import 'package:get/get.dart';
// import 'package:spiceglen_admin/qr/model/product_model.dart';
// import 'package:spiceglen_admin/qr/services/api_service_productdetail_screen.dart';

// class ProductDetailController extends GetxController {
//   final Rx<Product?> _product = Rx<Product?>(null);
//   final RxBool _isLoading = false.obs;

//   Product? get product => _product.value;
//   bool get isLoading => _isLoading.value;

//   @override
//   void onInit() {
//     super.onInit();

//     // ✅ Expecting productId passed as argument
//     final int? productId = Get.arguments as int?;
//     if (productId != null) {
//       fetchProductDetail(productId);
//     } else {
//       Get.snackbar("Error", "No product ID provided");
//     }
//   }

//   Future<void> fetchProductDetail(int productId) async {
//     _isLoading.value = true;
//     try {
//       final result = await ProductDetailApiService.getProductDetails(productId);
//       if (result != null) {
//         _product.value = result;
//         print("✅ Product loaded: ${result.name}");
//       } else {
//         Get.snackbar("Error", "Failed to load product details");
//       }
//     } catch (e) {
//       print("❌ Error: $e");
//       Get.snackbar("Error", "Something went wrong: $e");
//     } finally {
//       _isLoading.value = false;
//     }
//   }
// }
import 'package:get/get.dart';
import 'package:spiceglen_admin/qr/model/product_model.dart';
import 'package:spiceglen_admin/qr/services/api_service_productdetail_screen.dart';

class ProductDetailController extends GetxController {
  final Rx<Product?> _product = Rx<Product?>(null);
  final RxBool _isLoading = false.obs;

  Product? get product => _product.value;
  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    super.onInit();
    final int? productId = Get.arguments as int?;
    if (productId != null) {
      fetchProductDetail(productId);
    } else {
      Get.snackbar("Error", "No product ID provided");
    }
  }

  Future<void> fetchProductDetail(int productId) async {
    _isLoading.value = true;
    try {
      final result = await ProductDetailApiService.getProductDetails(productId);
      if (result != null) {
        _product.value = result;
        print("✅ Product loaded: ${result.title}");
      } else {
        Get.snackbar("Error", "Failed to load product details");
      }
    } catch (e) {
      print("❌ Error: $e");
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      _isLoading.value = false;
    }
  }
}


// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:spiceglen_admin/qr/controller/product_detail_controller.dart';

// class ProductDetailScreen extends StatelessWidget {
//   const ProductDetailScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(ProductDetailController());

//     return Scaffold(
//       appBar: AppBar(title: const Text("Product Details")),
//       body: Obx(() {
//         if (controller.isLoading) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         final product = controller.product;
//         if (product == null) {
//           return const Center(child: Text("No product found"));
//         }

//         return SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               if (product.imageUrl != null)
//                 Center(
//                   child: Image.network(
//                     product.imageUrl!,
//                     height: 200,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               const SizedBox(height: 16),
//               Text(product.name,
//                   style: const TextStyle(
//                       fontSize: 22, fontWeight: FontWeight.bold)),
//               Text("Barcode: ${product.barcode}"),
//               Text("Stock: ${product.stock}"),
//               if (product.description != null) ...[
//                 const SizedBox(height: 12),
//                 Text(product.description!),
//               ],
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }

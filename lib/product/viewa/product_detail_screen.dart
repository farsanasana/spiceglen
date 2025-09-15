
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:spiceglen_admin/product/controoler/product_controller.dart';


// class ProductDetailScreen extends StatelessWidget {
//   final ProductController controller = Get.put(ProductController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Get.back(),
//         ),
//         title: Text(
//           'Product',
//           style: TextStyle(
//             color: Colors.blue,
//             fontSize: 18,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: CircularProgressIndicator());
//         }

//         final product = controller.product.value;
//         if (product == null) {
//           return Center(child: Text('Product not found'));
//         }

//         return Padding(
//           padding: EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Product Image
//               Container(
//                 width: double.infinity,
//                 height: 200,
//                 decoration: BoxDecoration(
//                   color: Colors.purple[50],
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: product.image.isNotEmpty
//                     ? ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: Image.network(
//                           product.image,
//                           fit: BoxFit.cover,
//                           errorBuilder: (context, error, stackTrace) => _buildPlaceholderImage(),
//                         ),
//                       )
//                     : _buildPlaceholderImage(),
//               ),
//               SizedBox(height: 20),
              
//               // Product Name and Stock
//               Text(
//                 product.name,
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'Stocks : ${product.stocks}',
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.grey[600],
//                 ),
//               ),
//               SizedBox(height: 24),
              
//               // Details
//               Text(
//                 'Details',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 product.details,
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.grey[600],
//                   height: 1.5,
//                 ),
//               ),
//               SizedBox(height: 24),
              
//               // Stocks Update Section
//               Text(
//                 'Stocks Update',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'Total Stocks : ${product.stocks}',
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.grey[600],
//                 ),
//               ),
//               SizedBox(height: 16),
              
//               // Add Stock Input
//               TextField(
//                 controller: controller.stockController,
//                 keyboardType: TextInputType.number,
//                 decoration: InputDecoration(
//                   hintText: 'Enter additional stock',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 20),
              
//               Spacer(),
              
//               // Add Stock Button
//               Container(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: controller.addStock,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green[300],
//                     padding: EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: Text(
//                     'Add Stock',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.black,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }

//   Widget _buildPlaceholderImage() {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.purple[50],
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.image,
//               size: 50,
//               color: Colors.purple[200],
//             ),
//             SizedBox(height: 8),
//             Text(
//               'Product Image',
//               style: TextStyle(
//                 color: Colors.purple[300],
//                 fontSize: 14,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }}

// import relevant packages

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spiceglen_admin/product/controoler/product_controller.dart';


class ProductDetailPage extends StatelessWidget {
  final controller = Get.find<ProductController>();
  final stockController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final product = controller.productDetails;

    return Scaffold(
      appBar: AppBar(title: Text('Product Details')),
      body: Obx(() => controller.isLoading.value
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Image.network(product['imageUrl'] ?? '', height: 150),
                  Text(product['name'] ?? '', style: TextStyle(fontSize: 20)),
                  Text('Stock: ${product['stock']}'),
                  TextField(
                    controller: stockController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(labelText: 'Add Stock'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      final addedStock = int.tryParse(stockController.text);
                      if (addedStock != null) {
                        controller.updateStock(addedStock);
                      }
                    },
                    child: Text('Update Stock'),
                  )
                ],
              ),
            )),
    );
  }
}

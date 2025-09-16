import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spiceglen_admin/product/controoler/product_controller.dart';

class ProductDetailPage extends StatelessWidget {
  final ProductController controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        final product = controller.productDetails;

        if (product.isEmpty) {
          return Center(child: Text("No product data available"));
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Product image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
  imageUrl: product['image'] ?? "",
  height: 150,
  fit: BoxFit.cover,
  placeholder: (_, __) => Center(child: CircularProgressIndicator()),
  errorWidget: (_, __, ___) => Container(
    height: 150,
    color: Colors.grey[200],
    child: Icon(Icons.image_not_supported, size: 50),
  ),
)

              ),
              SizedBox(height: 16),

              // Product name
              Text(
                product['title'] ?? "No Title",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 8),
              Text("Stocks : ${product['stock'] ?? '0'}",
                  style: TextStyle(fontSize: 16)),

              SizedBox(height: 16),

              // Details section
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Details",
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 4),
              Text(
                product['description'] ??
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),

              SizedBox(height: 20),

              // Stock Update section
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Stocks Update",
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 4),
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Total Stocks : ${product['stock'] ?? '0'}",
                    style: TextStyle(fontSize: 14)),
              ),

              SizedBox(height: 30),

              // Add Stock Button
              ElevatedButton(
                onPressed: () => _showAddStockDialog(context),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: Colors.green[200],
                  foregroundColor: Colors.black,
                ),
                child: Text("Add Stock",
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        );
      }),
    );
  }

  // Dialog for adding stock
  void _showAddStockDialog(BuildContext context) {
    final qty = 1.obs;
    final Rx<DateTime?> expiryDate = Rx<DateTime?>(null);

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: Obx(() {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Quantity Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Quantity",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500)),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.remove_circle_outline),
                          onPressed: () {
                            if (qty.value > 1) qty.value--;
                          },
                        ),
                        Text(qty.value.toString(),
                            style: TextStyle(fontSize: 16)),
                        IconButton(
                          icon: Icon(Icons.add_circle_outline),
                          onPressed: () => qty.value++,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16),

                // Expiry Date
                Row(
                  children: [
                    Text("Expiry Date: ",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500)),
                    IconButton(
                      icon: Icon(Icons.calendar_today),
                      onPressed: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2100),
                        );
                        if (pickedDate != null) {
                          expiryDate.value = pickedDate;
                        }
                      },
                    ),
                  ],
                ),
                if (expiryDate.value != null)
                  Text(
                    "Selected: ${expiryDate.value!.toLocal()}".split(' ')[0],
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),

                SizedBox(height: 20),

                // Save Button
                ElevatedButton(
  onPressed: () {
    if (qty.value <= 0) {
      Get.snackbar("Error", "Please enter a valid stock quantity");
      return;
    }
    if (expiryDate.value == null) {
      Get.snackbar("Error", "Please select an expiry date");
      return;
    }

    controller.updateStockAndExpiry(
      qty.value,
      expiryDate.value!.toIso8601String(), // send expiry date in ISO format
    );

    Get.back(); // close the dialog or bottom sheet
  },
  style: ElevatedButton.styleFrom(
    minimumSize: Size(double.infinity, 45),
    backgroundColor: Colors.green[200],
    foregroundColor: Colors.black,
  ),
  child: Text(
    "Save",
    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  ),
)

              ],
            );
          }),
        );
      },
    );
  }
}

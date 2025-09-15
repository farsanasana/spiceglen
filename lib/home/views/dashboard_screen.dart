
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spiceglen_admin/home/controller/dashboard_controller.dart';
import 'package:spiceglen_admin/product/viewa/barcodeScreen.dart';

class DashboardScreen extends StatelessWidget {
  final DashboardController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
 
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: null, // Remove back button if not needed
        automaticallyImplyLeading: false, // This removes the back button completely
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Dashboard",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              "Welcome Admin",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          // Grid/Menu button
          IconButton(
            icon: Icon(
              Icons.qr_code_scanner,
              color: Colors.black,
              size: 24,
            ),
            onPressed: () {
              _openQRScanner(context);
            },
          ),
          // Profile/User button
          IconButton(
            icon: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.grey[800],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person,
                color: Colors.white,
                size: 20,
              ),
            ),
            onPressed: () {
              // Add your profile action here
            },
          ),
          SizedBox(width: 8), // Add some padding from the right edge
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        final data = controller.dashboardData.value;
        if (data == null) {
          return Center(child: Text("No data found"));
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Align welcome text to the start
            children: [
              // Text("Welcome Admin", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              // SizedBox(height: 20),
              // New Orders Card
              _buildLargeCard(
                "New Orders",
                data.newOrders,
                Colors.green.shade200,
                Icons.notifications,
              ),
              SizedBox(height: 10),
              // Pending and Complete Orders Cards
              Row(
                children: [
                  Expanded(
                    child: _buildSmallCard(
                      "Pending Orders",
                      data.pendingOrders,
                      Colors.yellow.shade200,
                      Icons.timer,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: _buildSmallCard(
                      "Complete Orders",
                      data.completeOrders,
                      Colors.green.shade100,
                      Icons.check_circle,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              // Total Products and Categories Cards
              Row(
                children: [
                  Expanded(
                    child: _buildSmallCard(
                      "Total Products",
                      data.totalProducts,
                      Colors.pink.shade100,
                      Icons.shopping_bag,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: _buildSmallCard(
                      "Total Categories",
                      data.totalCategories,
                      Colors.red.shade100,
                      Icons.category,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
 void _openQRScanner(BuildContext context) async {
    final scannedData = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QRScannerPage(),
      ),
    );
    
    // Handle the scanned data here
    if (scannedData != null) {
      print("Scanned QR Code: $scannedData");
      // You can add logic here to search for the product using the scanned data
      // For example: controller.searchProductByQR(scannedData);
      
      // Show a snackbar with the scanned data
      Get.snackbar(
        "QR Code Scanned",
        "Product ID: $scannedData",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    }
  }
  // A different card widget for the larger "New Orders" card
  Widget _buildLargeCard(String title, int value, Color color, IconData icon) {
    return Card(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 30),
                SizedBox(height: 8),
                Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text("Counting Every Connections", style: TextStyle(fontSize: 12)),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(value.toString(), style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                Text("Click Here", style: TextStyle(color: Colors.blue)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Common card widget for the smaller cards
  Widget _buildSmallCard(String title, int value, Color color, IconData icon) {
    return Card(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(icon, size: 30),
            SizedBox(height: 8),

            Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(value.toString(), style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text("View All", style: TextStyle(color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}


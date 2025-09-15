// import 'package:get/get.dart';
// import 'package:spiceglen_admin/login/services/login_services.dart';

// class LoginController extends GetxController {
//   var isLoading = false.obs;
//   var obscurePassword = true.obs;

//   final ApiService _apiService = ApiService();

//   Future<void> login(String email, String password) async {
//     try {
//       isLoading.value = true;
//       final response = await _apiService.login(email, password);
//       Get.snackbar("Success", "Welcome back, ${response['user']['name']}");
//       // Navigate to Home
//       // Get.offAll(() => HomeView());
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }

import 'package:get/get.dart';
import 'package:spiceglen_admin/routes/app_routes.dart';
import 'package:spiceglen_admin/login/services/login_services.dart';

class LoginController extends GetxController {
  var isLoading = false.obs;
  var obscurePassword = true.obs;

  final ApiService _apiService = ApiService();

  Future<void> login(String email, String password) async {
    // Validation
    if (email.isEmpty) {
      Get.snackbar(
        "Error", 
        "Please enter username",
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      return;
    }

    if (password.isEmpty) {
      Get.snackbar(
        "Error", 
        "Please enter password",
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      return;
    }

    try {
      isLoading.value = true;
      final response = await _apiService.login(email, password);
      
      // Handle different response structures
      String userName = "User";
      
      // Try different possible response structures
      if (response['data'] != null && response['data']['name'] != null) {
        userName = response['data']['name'];
      } else if (response['user'] != null && response['user']['name'] != null) {
        userName = response['user']['name'];
      } else if (response['name'] != null) {
        userName = response['name'];
      }
      
      Get.snackbar(
        "Success", 
        "Welcome back, $userName!",
        backgroundColor: Get.theme.colorScheme.primary,
        colorText: Get.theme.colorScheme.onPrimary,
      );
      
      // Navigate to Home
      Get.offAllNamed(AppRoutes.dashboard);
      
    } catch (e) {
      String errorMessage = e.toString().replaceAll('Exception: ', '');
      Get.snackbar(
        "Error", 
        errorMessage,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
        duration: Duration(seconds: 4),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }
}
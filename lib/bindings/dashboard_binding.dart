import 'package:get/get.dart';
import 'package:spiceglen_admin/home/controller/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    // Get.lazyPut<ScannerController>(() => ScannerController());
  }
}

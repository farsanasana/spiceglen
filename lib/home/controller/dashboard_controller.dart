import 'package:get/get.dart';
import '../models/dashboard_model.dart';
import '../services/api_service.dart';

class DashboardController extends GetxController {
  var isLoading = true.obs;
  var dashboardData = Rxn<DashboardModel>();

  @override
  void onInit() {
    fetchDashboardData();
    super.onInit();
  }

  Future<void> fetchDashboardData() async {
    try {
      isLoading(true);
      dashboardData.value = await ApiService.fetchDashboardData();
    } finally {
      isLoading(false);
    }
  }
}

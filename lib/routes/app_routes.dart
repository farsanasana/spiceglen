import 'package:get/get.dart';
import 'package:spiceglen_admin/bindings/dashboard_binding.dart';
import 'package:spiceglen_admin/home/views/dashboard_screen.dart';
import 'package:spiceglen_admin/login/views/login_views.dart';
import 'package:spiceglen_admin/product/viewa/barcodeScreen.dart';
import 'package:spiceglen_admin/product/viewa/product_detail_screen.dart';

class AppRoutes {
  static const dashboard = '/dashboard';
  static const login = '/login';
  static const scanner = '/scanner';
  static const productDetail = '/productDetail';

  static final routes = [
    GetPage(
      name: login,
      page: () => LoginViewss(),
    ),
    GetPage(
      name: dashboard,
      page: () => DashboardScreen(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: scanner,
      page: () => QRScannerPage(),
    ),
    GetPage(
      name: productDetail,
      page: () => ProductDetailPage(),
      
    ),
  ];
}

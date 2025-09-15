import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spiceglen_admin/routes/app_routes.dart';

void main() {
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.login,   // start from login
      getPages: AppRoutes.routes,      // all routes defined here
    ),
  );
}

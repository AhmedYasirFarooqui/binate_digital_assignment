// lib/main.dart
import 'package:ahmed_yasir_binate_digital_task/views/login_view.dart';
import 'package:ahmed_yasir_binate_digital_task/views/user_detail_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/auth_controller.dart';
import 'core/services/api_service.dart';
import 'core/services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services
  await Get.putAsync<StorageService>(() async {
    final service = StorageService();
    await service.init();
    return service;
  }, permanent: true);

  Get.put<ApiService>(ApiService(), permanent: true);
  Get.put<AuthController>(AuthController(), permanent: true);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final AuthController authController = Get.find<AuthController>();

  MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Login API Test',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        useMaterial3: true,
      ),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => LoginView()),
        GetPage(name: '/login', page: () => LoginView()),
        GetPage(name: '/user-details', page: () => UserDetailsView()),
      ],
      home: Obx(() {
        if (authController.isLoggedIn.value) {
          return UserDetailsView();
        } else {
          return LoginView();
        }
      }),
    );
  }
}
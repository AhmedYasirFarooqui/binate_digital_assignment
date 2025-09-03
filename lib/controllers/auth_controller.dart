import 'package:ahmed_yasir_binate_digital_task/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/constants/app_constants.dart';
import '../core/services/api_service.dart';
import '../core/services/storage_service.dart';

class AuthController extends GetxController {
  final ApiService apiService = Get.find<ApiService>();
  final StorageService storageService = Get.find<StorageService>();

  final Rx<bool> isLoading = false.obs;
  final Rx<String> errorMessage = ''.obs;
  final Rx<UserData?> currentUser = Rx<UserData?>(null);
  final Rx<bool> isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await apiService.post(
        AppConstants.loginEndpoint,
        data: {
          'email': email,
          'password': password,
          'role': 'user',
        },
      );

      if (response.statusCode == 200) {
        final user = UserData.fromJson(response.data);
        currentUser.value = user;

        await storageService.saveString(
            AppConstants.userDataKey, user.toJsonString());

        await storageService.saveString(
          AppConstants.authTokenKey,
          user.data?.token ?? "",
        );

        isLoggedIn.value = true;
        errorMessage.value = '';
        Get.offAllNamed('/user-details');
      } else {
        throw Exception(
            'Login failed with status code: ${response.statusCode}');
      }
    } catch (e) {
      errorMessage.value = e.toString();
      debugPrint('Login error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await storageService.remove(AppConstants.userDataKey);
    await storageService.remove(AppConstants.authTokenKey);
    currentUser.value = null;
    isLoggedIn.value = false;
    Get.offAllNamed('/login');
  }

  Future<void> checkLoginStatus() async {
    try {
      final userDataString = storageService.getString(AppConstants.userDataKey);
      if (userDataString != null) {
        final user = UserData.fromString(userDataString);
        currentUser.value = user;
        isLoggedIn.value = true;
      }
    } catch (e) {
      debugPrint('Error checking login status: $e');
      await logout();
    }
  }
}

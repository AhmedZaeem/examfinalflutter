import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:examfinal/core/routes/app_routes.dart';

class LoginController extends GetxController {
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final selectedCountryCode = "+970".obs;
  final isPasswordVisible = false.obs;

  final countryCodes = ["+970", "+966", "+971", "+962", "+20"];

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void login() {
    if (phoneController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      Get.offAllNamed(homeScreen);
    } else {
      Get.snackbar(
        "Error",
        "Please fill in all fields",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}


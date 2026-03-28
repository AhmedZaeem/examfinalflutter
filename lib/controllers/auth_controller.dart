import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:examfinal/core/routes/app_routes.dart';
import 'package:examfinal/core/services/hive_service.dart';
import 'package:examfinal/core/services/translation_service.dart';
import 'package:examfinal/core/utils/lang_constants.dart';

class AuthController extends GetxController {
  final _storage = GetStorage();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final isPasswordVisible = false.obs;
  final isGuest = false.obs;
  final isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    isLoggedIn.value = _storage.read('isLoggedIn') ?? false;
    isGuest.value = _storage.read('isGuest') ?? false;
  }

  bool get shouldSkipLogin => isLoggedIn.value || isGuest.value;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login() async {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        translate(LangConstants.error),
        translate(LangConstants.fillAllFields),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 10,
        icon: const Icon(Icons.error_outline, color: Colors.white),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    bool isValid = await HiveService.validateUser(username, password);
    if (isValid) {
      isGuest.value = false;
      isLoggedIn.value = true;
      _storage.write('isLoggedIn', true);
      _storage.write('isGuest', false);
      _storage.write('username', username);
      Get.offAllNamed(homeScreen);
    } else {
      Get.snackbar(
        translate(LangConstants.error),
        translate(LangConstants.invalidCredentials),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 10,
        icon: const Icon(Icons.error_outline, color: Colors.white),
        duration: const Duration(seconds: 2),
      );
    }
  }

  void skipLogin() {
    isGuest.value = true;
    isLoggedIn.value = false;
    _storage.write('isGuest', true);
    _storage.write('isLoggedIn', false);
    Get.offAllNamed(homeScreen);
  }

  void logout() {
    isLoggedIn.value = false;
    isGuest.value = false;
    _storage.write('isLoggedIn', false);
    _storage.write('isGuest', false);
    _storage.remove('username');
    usernameController.clear();
    passwordController.clear();
    Get.offAllNamed(loginScreen);
  }

  bool checkActionPermission() {
    if (isGuest.value) {
      Get.offAllNamed(loginScreen);
      return false;
    }
    return true;
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

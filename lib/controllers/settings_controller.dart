import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {
  final _storage = GetStorage();
  final isDarkMode = false.obs;
  final isArabic = false.obs;

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = _storage.read('isDarkMode') ?? false;
    isArabic.value = _storage.read('isArabic') ?? false;
  }

  void toggleTheme(bool value) {
    isDarkMode.value = value;
    _storage.write('isDarkMode', value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  void toggleLanguage(bool value) {
    isArabic.value = value;
    _storage.write('isArabic', value);
    final newLocale =
        value ? const Locale('ar', 'SA') : const Locale('en', 'US');
    Get.updateLocale(newLocale);
  }
}

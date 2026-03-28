import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:examfinal/controllers/settings_controller.dart';
import 'package:examfinal/controllers/auth_controller.dart';
import 'package:examfinal/core/utils/theme_manager.dart';
import 'package:examfinal/core/services/translation_service.dart';
import 'package:examfinal/core/utils/lang_constants.dart';

class SettingsPopup {
  static void show() {
    final controller = Get.find<SettingsController>();
    Get.dialog(
      Obx(
        () => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            translate(LangConstants.settings),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translate(LangConstants.language),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          controller.isArabic.value
                              ? translate(LangConstants.arabic)
                              : translate(LangConstants.english),
                          style: const TextStyle(
                            color: ThemeManager.secondaryColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: controller.isArabic.value,
                    activeTrackColor: ThemeManager.primaryColor.withValues(alpha: 0.4),
                    thumbColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.selected)) {
                        return ThemeManager.primaryColor;
                      }
                      return null;
                    }),
                    onChanged: (value) => controller.toggleLanguage(value),
                  ),
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    translate(LangConstants.darkMode),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Switch(
                    value: controller.isDarkMode.value,
                    activeTrackColor: ThemeManager.primaryColor.withValues(alpha: 0.4),
                    thumbColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.selected)) {
                        return ThemeManager.primaryColor;
                      }
                      return null;
                    }),
                    onChanged: (value) => controller.toggleTheme(value),
                  ),
                ],
              ),
              const Divider(),
              const SizedBox(height: 4),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Get.back();
                    Get.find<AuthController>().logout();
                  },
                  icon: const Icon(Icons.logout, size: 18),
                  label: Text(
                    translate(LangConstants.logout),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade400,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text(
                translate(LangConstants.close),
                style: const TextStyle(
                  color: ThemeManager.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

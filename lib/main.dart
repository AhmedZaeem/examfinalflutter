import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:examfinal/core/routes/app_routes.dart';
import 'package:examfinal/core/utils/theme_manager.dart';
import 'package:examfinal/core/services/hive_service.dart';
import 'package:examfinal/core/services/translation_service.dart';
import 'package:examfinal/controllers/auth_controller.dart';
import 'package:examfinal/controllers/cart_controller.dart';
import 'package:examfinal/controllers/settings_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await HiveService.init();
  await GetStorage.init();
  final authController = Get.put(AuthController(), permanent: true);
  Get.put(CartController(), permanent: true);
  Get.put(SettingsController(), permanent: true);
  runApp(MyApp(isLoggedIn: authController.shouldSkipLogin));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    final storage = GetStorage();
    final isDark = storage.read('isDarkMode') ?? false;
    final isArabic = storage.read('isArabic') ?? false;

    return GetMaterialApp(
      title: 'Event Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeManager.lightTheme,
      darkTheme: ThemeManager.darkTheme,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('ar', 'SA'),
      ],
      locale: isArabic ? const Locale('ar', 'SA') : const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
      initialRoute: isLoggedIn ? homeScreen : loginScreen,
      getPages: appRoutes(),
    );
  }
}


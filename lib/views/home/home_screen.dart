import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:examfinal/controllers/home_controller.dart';
import 'package:examfinal/core/utils/theme_manager.dart';
import 'package:examfinal/core/services/translation_service.dart';
import 'package:examfinal/core/utils/lang_constants.dart';
import 'package:examfinal/views/widgets/cart_badge.dart';
import 'package:examfinal/views/widgets/hall_card_widget.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Scaffold(
      body: Column(
        children: [
          _buildAppBar(topPadding),
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 20),
                itemCount: controller.halls.length,
                itemBuilder: (context, index) {
                  final hall = controller.halls[index];
                  return Obx(
                    () {
                      controller.cartController.myBookings.length;
                      return HallCardWidget(
                        hall: hall,
                        onBook: () => controller.bookHall(hall),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(double topPadding) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: topPadding + 12,
        left: 20,
        right: 20,
        bottom: 20,
      ),
      color: ThemeManager.primaryColor,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  translate(LangConstants.hiUser),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  translate(LangConstants.welcomeBack),
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => CartBadge(
              count: controller.cartController.totalCartCount,
              onTap: controller.goToCart,
            ),
          ),
        ],
      ),
    );
  }
}

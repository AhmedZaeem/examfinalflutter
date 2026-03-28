import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:examfinal/controllers/cart_controller.dart';
import 'package:examfinal/core/utils/assets_manager.dart';
import 'package:examfinal/core/utils/theme_manager.dart';
import 'package:examfinal/core/services/translation_service.dart';
import 'package:examfinal/core/utils/lang_constants.dart';
import 'package:examfinal/views/widgets/cart_badge.dart';
import 'package:examfinal/views/widgets/cart_item_widget.dart';
import 'package:examfinal/views/widgets/settings_popup.dart';

class CartScreen extends GetView<CartController> {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Scaffold(
      body: Column(
        children: [
          _buildAppBar(topPadding),
          _buildCartBar(),
          Expanded(
            child: Obx(
              () => ListView(
                padding: const EdgeInsets.only(top: 8, bottom: 30),
                children: [
                  ...List.generate(
                    controller.myBookings.length,
                    (index) {
                      final item = controller.myBookings[index];
                      return CartItemWidget(
                        item: item,
                        onDelete: () => controller.removeBooking(item),
                        onEdit: () => CartItemWidget.showEditDialog(item),
                      );
                    },
                  ),
                  const SizedBox(height: 30),
                  _buildCouponSection(),
                  const SizedBox(height: 20),
                  _buildTotalSection(),
                ],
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
        top: topPadding + 10,
        left: 20,
        right: 20,
        bottom: 14,
      ),
      color: ThemeManager.primaryColor,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => Get.back(),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          Text(
            translate(LangConstants.booking),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () => SettingsPopup.show(),
              child: SvgPicture.asset(
                AssetsManager.settingIcon,
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartBar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      color: ThemeManager.primaryColor.withValues(alpha: 0.85),
      child: Obx(
        () => CartBadge(count: controller.totalCartCount),
      ),
    );
  }

  Widget _buildCouponSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: Text(
                translate(LangConstants.setCode),
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
            Expanded(
              child: TextField(
                controller: controller.promoCodeController,
                decoration: const InputDecoration(
                  hintText: "12345",
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16),
                ),
              ),
            ),
            GestureDetector(
              onTap: controller.applyCoupon,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: ThemeManager.primaryColor,
                  borderRadius: const BorderRadius.horizontal(
                    right: Radius.circular(9),
                  ),
                ),
                child: Text(
                  translate(LangConstants.check),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalSection() {
    return Obx(
      () {
        final original = controller.totalOriginalPrice;
        final discounted = controller.totalAfterDiscount;
        final hasDiscount =
            controller.isCodeApplied.value && controller.discountPercent.value > 0;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                translate(LangConstants.totalOrderValue),
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "${(hasDiscount ? discounted : original).toInt()} ${translate(LangConstants.sr)}",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (hasDiscount) ...[
                    const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(
                        "${original.toInt()} ${translate(LangConstants.sr)}",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade500,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}


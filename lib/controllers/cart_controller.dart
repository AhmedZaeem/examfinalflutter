import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:examfinal/models/hall_model.dart';
import 'package:examfinal/core/services/translation_service.dart';
import 'package:examfinal/core/utils/lang_constants.dart';

class CartController extends GetxController {
  final halls = <HallModel>[].obs;
  final myBookings = <HallModel>[].obs;
  final promoCodeController = TextEditingController();
  final discountPercent = 0.0.obs;
  final isCodeApplied = false.obs;

  void bookHall(HallModel hall) {
    hall.isBooked = !hall.isBooked;
    if (hall.isBooked) {
      if (!myBookings.contains(hall)) {
        myBookings.add(hall);
      }
    } else {
      myBookings.remove(hall);
    }
    halls.refresh();
    myBookings.refresh();
  }

  void removeBooking(HallModel hall) {
    hall.isBooked = false;
    myBookings.remove(hall);
    halls.refresh();
    myBookings.refresh();
  }

  void updateBooking(HallModel hall, {String? name, String? location, double? price}) {
    if (name != null) hall.name = name;
    if (location != null) hall.location = location;
    if (price != null) hall.price = price;
    halls.refresh();
    myBookings.refresh();
  }

  int get totalCartCount => myBookings.length;

  double get totalOriginalPrice {
    double total = 0;
    for (var item in myBookings) {
      total += item.price;
    }
    return total;
  }

  double get discountAmount =>
      totalOriginalPrice * (discountPercent.value / 100);

  double get totalAfterDiscount => totalOriginalPrice - discountAmount;

  void applyCoupon() {
    String code = promoCodeController.text.trim();
    if (code == "123A") {
      discountPercent.value = 10;
      isCodeApplied.value = true;
      _showSuccessSnackbar(translate(LangConstants.discount10));
    } else if (code == "123B") {
      discountPercent.value = 20;
      isCodeApplied.value = true;
      _showSuccessSnackbar(translate(LangConstants.discount20));
    } else if (code == "123C") {
      discountPercent.value = 30;
      isCodeApplied.value = true;
      _showSuccessSnackbar(translate(LangConstants.discount30));
    } else {
      discountPercent.value = 0;
      isCodeApplied.value = false;
      Get.snackbar(
        translate(LangConstants.invalidCode),
        translate(LangConstants.invalidCodeMsg),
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

  void _showSuccessSnackbar(String message) {
    Get.snackbar(
      translate(LangConstants.couponApplied),
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade400,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 10,
      icon: const Icon(Icons.check_circle_outline, color: Colors.white),
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void onClose() {
    promoCodeController.dispose();
    super.onClose();
  }
}

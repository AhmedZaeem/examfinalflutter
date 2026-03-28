import 'package:get/get.dart';
import 'package:examfinal/models/hall_model.dart';
import 'package:examfinal/core/utils/assets_manager.dart';
import 'package:examfinal/core/routes/app_routes.dart';
import 'package:examfinal/controllers/cart_controller.dart';
import 'package:examfinal/controllers/auth_controller.dart';

class HomeController extends GetxController {
  final halls = <HallModel>[].obs;
  final cartController = Get.find<CartController>();
  final authController = Get.find<AuthController>();

  @override
  void onInit() {
    super.onInit();
    loadHalls();
  }

  void loadHalls() {
    halls.value = [
      HallModel(
        id: "1",
        name: "New Music Event on Dubai Botek for Valentine Day",
        date: "25.12.2020 ,08:30 AM",
        location: "Riyadh, Marash Tower",
        imagePath: AssetsManager.eventImage,
        rating: 4.5,
        price: 500,
      ),
      HallModel(
        id: "2",
        name: "Dubai Botek for Valentine Day",
        date: "25.12.2020 ,08:30 AM",
        location: "Riyadh, Marash Tower",
        imagePath: AssetsManager.eventImage,
        rating: 3.4,
        price: 500,
      ),
    ];
    cartController.halls.value = halls;
  }

  void goToCart() {
    Get.toNamed(cartScreen);
  }

  void bookHall(HallModel hall) {
    if (!authController.checkActionPermission()) return;
    cartController.bookHall(hall);
    halls.refresh();
  }
}

import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:examfinal/views/login/login_screen.dart';
import 'package:examfinal/views/home/home_screen.dart';
import 'package:examfinal/views/cart/cart_screen.dart';
import 'package:examfinal/bindings/login_binding.dart';
import 'package:examfinal/bindings/home_binding.dart';
import 'package:examfinal/bindings/cart_binding.dart';

const loginScreen = "/loginScreen";
const homeScreen = "/homeScreen";
const cartScreen = "/cartScreen";

List<GetPage> appRoutes() => [
      fadeTransitionPage(
        name: loginScreen,
        page: () => const LoginScreen(),
        binding: LoginBinding(),
      ),
      fadeTransitionPage(
        name: homeScreen,
        page: () => const HomeScreen(),
        binding: HomeBinding(),
      ),
      fadeTransitionPage(
        name: cartScreen,
        page: () => const CartScreen(),
        binding: CartBinding(),
      ),
    ];

GetPage fadeTransitionPage({
  required String name,
  required Widget Function() page,
  Bindings? binding,
}) {
  return GetPage(
    name: name,
    page: page,
    binding: binding,
    transitionDuration: const Duration(milliseconds: 200),
    transition: Transition.fadeIn,
    middlewares: [GetMiddlewareLogging()],
  );
}

class GetMiddlewareLogging extends GetMiddleware {
  @override
  GetPage? onPageCalled(GetPage? page) {
    log("${page?.name}");
    return super.onPageCalled(page);
  }
}



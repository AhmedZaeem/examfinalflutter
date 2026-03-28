import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:examfinal/controllers/auth_controller.dart';
import 'package:examfinal/core/utils/assets_manager.dart';
import 'package:examfinal/core/utils/theme_manager.dart';
import 'package:examfinal/core/services/translation_service.dart';
import 'package:examfinal/core/utils/lang_constants.dart';
import 'package:examfinal/views/widgets/login_text_field.dart';
import 'package:examfinal/views/widgets/login_password_field.dart';

class LoginScreen extends GetView<AuthController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildLogoSection(topPadding),
            _buildFormCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoSection(double topPadding) {
    return Container(
      width: double.infinity,
      color: ThemeManager.primaryColor,
      padding: EdgeInsets.only(top: topPadding + 30, bottom: 30),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Image.asset(
              AssetsManager.logoImage,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            translate(LangConstants.testApp),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            translate(LangConstants.forEvents),
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormCard(BuildContext context) {
    return Container(
      width: double.infinity,
      transform: Matrix4.translationValues(0, -30, 0),
      padding: const EdgeInsets.only(left: 24, right: 24, top: 32, bottom: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            translate(LangConstants.testApp),
            style: const TextStyle(
              color: ThemeManager.secondaryColor,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            translate(LangConstants.hiSignin),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 28),
          LoginTextField(
            textController: controller.usernameController,
            hintText: "admin",
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 16),
          Obx(
            () => LoginPasswordField(
              textController: controller.passwordController,
              hintText: "********",
              obscureText: !controller.isPasswordVisible.value,
              onToggleVisibility: controller.togglePasswordVisibility,
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              translate(LangConstants.forgotPassword),
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    translate(LangConstants.newMember),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      translate(LangConstants.signUp),
                      style: const TextStyle(
                        color: ThemeManager.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: 140,
                height: 48,
                child: ElevatedButton(
                  onPressed: controller.login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ThemeManager.primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    translate(LangConstants.login),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 50),
          Center(
            child: GestureDetector(
              onTap: controller.skipLogin,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    translate(LangConstants.getStartNow),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward, size: 18, color: Colors.black87),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}


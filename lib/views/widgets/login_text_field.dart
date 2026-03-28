import 'package:flutter/material.dart';
import 'package:examfinal/core/utils/theme_manager.dart';

class LoginTextField extends StatelessWidget {
  final TextEditingController textController;
  final String hintText;
  final TextInputType keyboardType;
  final Widget? prefixWidget;

  const LoginTextField({
    super.key,
    required this.textController,
    required this.hintText,
    this.keyboardType = TextInputType.text,
    this.prefixWidget,
  });

  @override
  Widget build(BuildContext context) {
    if (prefixWidget != null) {
      return Row(
        children: [
          prefixWidget!,
          const SizedBox(width: 10),
          Expanded(
            child: _buildField(),
          ),
        ],
      );
    }
    return _buildField();
  }

  Widget _buildField() {
    return TextField(
      controller: textController,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: ThemeManager.secondaryColor.withValues(alpha: 0.6),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ThemeManager.primaryColor, width: 1.5),
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';

class CountryCodeDropdown extends StatelessWidget {
  final String selectedCode;
  final List<String> codes;
  final ValueChanged<String?> onChanged;

  const CountryCodeDropdown({
    super.key,
    required this.selectedCode,
    required this.codes,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedCode,
          icon: const Icon(Icons.keyboard_arrow_down, size: 18),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          items: codes
              .map((code) => DropdownMenuItem(
                    value: code,
                    child: Text(code),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}


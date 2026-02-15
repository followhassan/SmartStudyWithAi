import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  final RxBool isDark = false.obs;

  void toggleTheme() {
    isDark.value = !isDark.value;
  }

  Color get cardColor => isDark.value ? const Color(0xFF1E1E1E) : Colors.white;

  Color get primaryText =>
      isDark.value ? const Color(0xFFF1F5F9) : const Color(0xFF1A2332);

  Color get secondaryText =>
      isDark.value ? const Color(0xFFB7C0CC) : const Color(0xFF64748B);

  Color get inputFill =>
      isDark.value ? const Color(0xFF2A2A2A) : const Color(0xFFF6F8FB);

  Color get inputIconColor =>
      isDark.value ? const Color(0xFFB7C0CC) : const Color(0xFF94A3B8);

  Color get gearBg => isDark.value
      ? Colors.white.withValues(alpha: 0.14)
      : Colors.white.withValues(alpha: 0.18);

  Color get gearIcon => isDark.value ? Colors.white : Colors.black87;

  Color get cardTitleColor => const Color(0xFF7B61FF);

  List<Color> get buttonGradient => const <Color>[
    Color(0xFF7B61FF),
    Color(0xFF7D3BF8),
    Color(0xFF9E3EA0),
  ];

  Color get buttonTextColor => Colors.white;
}

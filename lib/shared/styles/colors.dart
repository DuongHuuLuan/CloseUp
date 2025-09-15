import 'package:flutter/material.dart';

class AppColors {
  // Các màu nền
  static const Color backgroundLight = Color(0xFFF4F6F6); // nền sáng
  static const Color backgroundDark = Color(0xFF121212); // nền tối

  // Các màu bề mặt
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color onSurfaceLight = Color(0x00000000);
  static const Color onSurfaceVariantLight = Color(0xFF616161);
  static const Color surfaceDark = Color(0x00000000);
  static const Color onSurfaceDark = Color(0xFFFFFFFF);
  static const Color onSurfaceVariantDark = Color(0x8AFFFFFF);

  // Các màu chính
  static const Color primary = Color(0xFF2E7D32); // xanh lá đậm
  static const Color onPrimary = Colors.white; // chữ trên nền primary
  static const Color secondary = Color(0xFF66BB6A); // xanh lá nhạ
  static const Color onSecondary = Colors.black; // chữ trên nền secondary
  static const Color accent = Color.fromARGB(255, 196, 172, 136); // cam tươi
  static const Color onAccent = Colors.black; // chữ trên nền accent

  /// Các màu trạng thái
  static const Color success = Color(0xFF388E3C);
  static const Color onSuccess = Colors.white;
  static const Color warning = Colors.amber;
  static const Color onWarning = Colors.black;
  static const Color error = Color(0xFFD32F2F);
  static const Color onError = Colors.white;

  // Các màu khác
  static const Color gold = Colors.amber;
}

import 'package:flutter/material.dart';

class PageControllerProvider extends ChangeNotifier {
  late final PageController pageController;

  PageControllerProvider() {
    // Tạo một controller duy nhất khi provider được tạo
    pageController = PageController(initialPage: 1); // ví dụ bắt đầu ở giữa
  }

  void goToPage(int page) {
    if (pageController.hasClients) {
      pageController.animateToPage(
        page,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}

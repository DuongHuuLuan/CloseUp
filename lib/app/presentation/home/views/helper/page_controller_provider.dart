// page_controller_provider.dart
import 'package:flutter/material.dart';

class PageControllerProvider extends ChangeNotifier {
  late final PageController pageController;

  PageControllerProvider() {
    pageController = PageController(
      initialPage: 0,
    ); // Bắt đầu từ bài đăng đầu tiên
    pageController.addListener(_onPageChanged);
  }

  int get currentPage {
    if (!pageController.hasClients) return 1;
    return pageController.page?.round() ?? 1;
  }

  void _onPageChanged() {
    notifyListeners(); // Cập nhật UI khi trang thay đổi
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
    pageController.removeListener(_onPageChanged);
    pageController.dispose();
    super.dispose();
  }
}

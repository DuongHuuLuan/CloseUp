// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:locket_clone/app/presentation/others/viewmodels/data/privacy.dart';

class PrivacyViewModel extends ChangeNotifier {
  final ScrollController scrollController = ScrollController();
  bool _showBackToTop = false;
  bool _accepted = false;

  bool get showBackToTop => _showBackToTop;
  bool get accepted => _accepted;

  final String supportEmail = Privacy.supportEmail;

  PrivacyViewModel() {
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final show = scrollController.offset > 240;
    if (show != _showBackToTop) {
      _showBackToTop = show;
      notifyListeners();
    }
  }

  void toggleAccept(bool value) {
    _accepted = value;
    notifyListeners();
  }

  Future<void> sendEmail(BuildContext context) async {
    final uri = Uri(
      scheme: 'mailto',
      path: supportEmail,
      queryParameters: {'subject': 'Hỏi về Chính sách bảo mật - Locket Clone'},
    );
    try {
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        _showSnack(context, 'Không thể mở ứng dụng email.');
      }
    } catch (e) {
      _showSnack(context, 'Có lỗi khi mở email.');
    }
  }

  Future<void> copyEmail(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: supportEmail));
    _showSnack(context, 'Địa chỉ email đã được sao chép');
  }

  void _showSnack(BuildContext context, String message) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void scrollToTop() {
    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.dispose();
  }
}

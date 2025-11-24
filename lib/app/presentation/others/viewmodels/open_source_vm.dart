// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:locket_clone/app/presentation/others/viewmodels/data/licenses.dart';

class OpenSourceViewModel extends ChangeNotifier {
  final ScrollController scrollController = ScrollController();
  bool _showBackToTop = false;
  String _query = '';

  bool get showBackToTop => _showBackToTop;
  String get query => _query;

  final List<PackageLicense> _packages = LicensesData.packages;
  List<PackageLicense> _filtered = [];

  List<PackageLicense> get filteredPackages => _filtered;

  OpenSourceViewModel() {
    _filtered = _packages;
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final show = scrollController.offset > 240;
    if (show != _showBackToTop) {
      _showBackToTop = show;
      notifyListeners();
    }
  }

  void search(String query) {
    _query = query;
    final q = query.toLowerCase().trim();
    if (q.isEmpty) {
      _filtered = _packages;
    } else {
      _filtered = _packages.where((p) {
        return p.name.toLowerCase().contains(q) ||
            p.license.toLowerCase().contains(q) ||
            p.description.toLowerCase().contains(q);
      }).toList();
    }
    notifyListeners();
  }

  Future<void> openUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    try {
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        _showSnack(context, 'Không thể mở liên kết');
      }
    } catch (e) {
      _showSnack(context, 'Có lỗi khi mở liên kết');
    }
  }

  Future<void> copyPackage(BuildContext context, PackageLicense pkg) async {
    final text = '${pkg.name} — ${pkg.license}\n\n${pkg.description}';
    await Clipboard.setData(ClipboardData(text: text));
    _showSnack(context, '${pkg.name} đã được sao chép');
  }

  Future<void> copySupportEmail(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: LicensesData.supportEmail));
    _showSnack(context, 'Email hỗ trợ đã được sao chép');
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

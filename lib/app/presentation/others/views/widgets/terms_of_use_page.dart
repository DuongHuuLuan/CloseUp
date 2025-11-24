// ignore_for_file: unnecessary_to_list_in_spreads

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/presentation/others/viewmodels/data/terms.dart';
import 'package:locket_clone/app/presentation/others/viewmodels/terms_vm.dart';

class TermsOfUsePage extends StatelessWidget {
  const TermsOfUsePage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TermsViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Điều khoản sử dụng'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary.withOpacity(0.95),
                  Theme.of(context).colorScheme.primary.withOpacity(0.7),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(14),
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.white.withOpacity(0.12),
                  child: const Icon(Icons.rule_folder, size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ĐIỀU KHOẢN SỬ DỤNG',
                        style: AppFonts.style.headline.normal(context),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Quy định và trách nhiệm khi sử dụng dịch vụ',
                        style: AppFonts.style.bodySmall.variant(context),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => vm.sendEmail(context),
                  icon: const Icon(Icons.email_outlined),
                  tooltip: 'Liên hệ hỗ trợ',
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Scrollbar(
                controller: vm.scrollController,
                thumbVisibility: true,
                child: SingleChildScrollView(
                  controller: vm.scrollController,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Giới thiệu', style: AppFonts.style.titleLarge),
                        const SizedBox(height: 8),
                        Text(
                          Terms.intro,
                          style: AppFonts.style.bodyLarge.normal(context),
                        ),
                        const SizedBox(height: 12),

                        ...Terms.sections.map((section) {
                          return Column(
                            children: [
                              _buildSectionTile(
                                context: context,
                                title: section['title']!,
                                content: section['content']!,
                              ),
                              const Divider(),
                            ],
                          );
                        }).toList(),

                        _buildContactSection(context, vm),
                        _buildAcceptSection(context, vm),
                        _buildFooter(context),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: vm.showBackToTop
          ? FloatingActionButton.small(
              onPressed: vm.scrollToTop,
              child: const Icon(Icons.arrow_upward),
            )
          : null,
    );
  }

  Widget _buildSectionTile({
    required BuildContext context,
    required String title,
    required String content,
  }) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(top: 8, bottom: 8),
      title: Text(title, style: AppFonts.style.titleLarge),
      children: [
        Text(content, style: AppFonts.style.bodyLarge.normal(context)),
      ],
    );
  }

  Widget _buildContactSection(BuildContext context, TermsViewModel vm) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('8. Liên hệ', style: AppFonts.style.titleLarge.bold()),
        const SizedBox(height: 8),
        Text(
          'Nếu bạn có bất kỳ câu hỏi nào về điều khoản sử dụng, vui lòng liên hệ: ${vm.supportEmail}',
          style: AppFonts.style.bodyLarge.normal(context),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton(
              onPressed: () => vm.copyEmail(context),
              icon: const Icon(Icons.copy_outlined),
              tooltip: 'Sao chép email',
            ),
            IconButton(
              onPressed: () => vm.sendEmail(context),
              icon: const Icon(Icons.send_outlined),
              tooltip: 'Gửi email',
            ),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildAcceptSection(BuildContext context, TermsViewModel vm) {
    return Column(
      children: [
        Row(
          children: [
            Checkbox(
              value: vm.accepted,
              onChanged: (v) => vm.toggleAccept(v ?? false),
            ),
            Expanded(
              child: Text(
                'Tôi đã đọc và đồng ý với Điều khoản sử dụng',
                style: AppFonts.style.bodyLarge.normal(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: vm.accepted
                ? () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Xác nhận'),
                        content: const Text(
                          'Cảm ơn bạn đã đồng ý với Điều khoản sử dụng.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => context.pop(),
                            child: const Text('Đóng'),
                          ),
                        ],
                      ),
                    );
                  }
                : null,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              vm.accepted ? 'Đã đồng ý' : 'Đồng ý với điều khoản',
              style: AppFonts.style.bodyLarge.bold(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        Center(
          child: Text(
            '© 2025 CloseUp. Tất cả các quyền được bảo lưu.',
            style: AppFonts.style.bodySmall.variant(context),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

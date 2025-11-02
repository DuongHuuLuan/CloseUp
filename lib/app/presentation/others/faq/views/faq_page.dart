import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/others/faq/views/widgets/faq_footer.dart';
import 'package:locket_clone/app/presentation/others/faq/views/widgets/faq_search.dart';
import 'package:locket_clone/app/presentation/others/faq/views/widgets/faq_title.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/presentation/others/faq/viewmodels/faq_vm.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _FaqViewContent();
  }
}

class _FaqViewContent extends StatefulWidget {
  const _FaqViewContent({super.key});

  @override
  State<_FaqViewContent> createState() => _FaqViewContentState();
}

class _FaqViewContentState extends State<_FaqViewContent> {
  final TextEditingController _searchController = TextEditingController();

  void _showCopySnackBar(String email) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đã sao chép email hỗ trợ: $email')),
      );
    }
  }

  void _showLaunchErrorSnackBar(String email) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Không thể mở ứng dụng email. Vui lòng gửi trực tiếp đến $email',
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<FaqViewModel>();
    final actionViewModel = context.read<FaqViewModel>();
    final color = AppThemes.colors(context);
    final caption = color.onSurfaceVariant;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'FAQ - Câu hỏi thường gặp',
          style: AppFonts.style.title.normal(context),
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/setting');
            }
          },
          icon: Icon(Icons.arrow_back, color: color.onSurfaceVariant),
        ),
        backgroundColor: Colors.transparent,
      ),
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF1C1C1E)
          : const Color(0xFFF2F2F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              FaqSearch(
                controller: _searchController,
                onChanged: (value) => actionViewModel.updateQuery(value),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    '${vm.filteredFaqs.length} kết quả',
                    style: AppFonts.style.label
                        .normal(context)
                        .copyWith(color: caption),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    icon: Icon(Icons.mail_outline),
                    onPressed: () async {
                      await actionViewModel.copySupportEmail();
                      _showCopySnackBar(vm.supportEmail);
                    },
                    label: Text(
                      'Liên hệ hỗ trợ',
                      style: AppFonts.style.label.normal(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Expanded(
                child: vm.filteredFaqs.isEmpty
                    ? Center(
                        child: Text(
                          'Không tìm thấy kết quả phù hợp',
                          style: AppFonts.style.body.normal(context),
                        ),
                      )
                    : ListView.builder(
                        itemCount: vm.filteredFaqs.length,
                        itemBuilder: (context, index) {
                          final item = vm.filteredFaqs[index];
                          return FaqTitle(
                            answer: item['a']!,
                            question: item['q']!,
                          );
                        },
                      ),
              ),
              const SizedBox(height: 8),
              Divider(color: caption),
              FaqFooter(
                onEmail: () async {
                  await actionViewModel.copySupportEmail();
                  _showCopySnackBar(vm.supportEmail);
                },
                onReport: () async {
                  try {
                    await actionViewModel.reportBug();
                  } catch (error) {
                    _showLaunchErrorSnackBar(vm.supportEmail);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

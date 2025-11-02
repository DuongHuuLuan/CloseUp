import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';

class ReviewAppTile extends StatelessWidget {
  const ReviewAppTile({super.key});

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    final vm = context.read<SettingsViewModel>();

    return ListTile(
      leading: Icon(Icons.star_rate_rounded, color: color.onSurfaceVariant),
      title: Text(
        'Đánh giá ứng dụng',
        style: AppFonts.style.bodyLarge.normal(context).bold(),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        // Gọi ViewModel để xử lý nghiệp vụ
        vm.reviewApp(context);
      },
    );
  }
}

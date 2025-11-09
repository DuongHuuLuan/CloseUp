import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';

class FaqFooter extends StatelessWidget {
  const FaqFooter({super.key, required this.onEmail, required this.onReport});

  final VoidCallback onReport;
  final VoidCallback onEmail;

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: CustomButton(
              label: 'Báo lỗi',
              btnHeight: 40,
              onPressed: onReport,
              btnColor: Colors.transparent,
              labelColor: color.onSurface,
              icon: Icons.bug_report_outlined,
              iconColor: color.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: CustomButton(
              label: 'Email hỗ trợ',
              onPressed: onEmail,
              btnHeight: 40,
              btnColor: color.primary,
              labelColor: color.onPrimary,
              icon: Icons.email,
              iconColor: color.onPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

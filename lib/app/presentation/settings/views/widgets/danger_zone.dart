import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/colors.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';

class DangerZoneSection extends StatelessWidget {
  const DangerZoneSection({super.key});

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    final vm = context.read<SettingsViewModel>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(
          'Vùng nguy hiểm',
          style: AppFonts.style.titleLarge.normal(context).bold(),
        ),

        ListTile(
          leading: Icon(Icons.delete, color: color.error),
          title: Text(
            'Xóa tài khoản',
            style: AppFonts.style.bodyLarge.apply(color: color.error).bold(),
          ),
          onTap: () {
            // Mở dialog xác nhận, sau đó gọi vm.deleteAccount()
          },
        ),

        ListTile(
          leading: Icon(Icons.logout, color: color.onSurfaceVariant),
          title: Text(
            'Đăng xuất',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          onTap: () async {
            final navigator = GoRouter.of(context);

            await vm.logout();

            navigator.go('/opening');
          },
        ),
      ],
    );
  }
}

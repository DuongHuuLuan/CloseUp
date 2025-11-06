import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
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

        const SizedBox(height: 10),

        ListTile(
          leading: Icon(Icons.delete, color: color.error),
          title: Text(
            'Xóa tài khoản',
            style: AppFonts.style.bodyLarge.apply(color: color.error).bold(),
          ),
          onTap: () async {
            final bool confirmDelete =
                await showDialog<bool>(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text('Xác nhận Xóa Tài Khoản'),
                      content: Text(
                        'Bạn có chắc chắn muốn xóa tài khoản khỏi ứng dụng không?. Hành động này không thể hoàn tác!.',
                      ),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                            return Navigator.of(context).pop(false);
                          },
                          child: Text('Hủy'),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: color.primary,
                          ),
                          onPressed: () {
                            Navigator.of(context).pop(true);
                          },
                          child: Text('Xóa tài khoản'),
                        ),
                      ],
                    );
                  },
                ) ??
                false;

            if (confirmDelete) {
              await vm.deleteAccount();
            }
          },
        ),

        ListTile(
          leading: Icon(Icons.logout, color: color.onSurfaceVariant),
          title: Text(
            'Đăng xuất',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          onTap: () async {
            final bool confirmLogout =
                await showDialog<bool>(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text('Xác nhận Đăng xuất'),
                      content: Text(
                        'Bạn có chắc chắn muốn đăng xuất khỏi ứng dụng không?',
                      ),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                            return Navigator.of(context).pop(false);
                          },
                          child: Text('Hủy'),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: color.primary,
                          ),
                          onPressed: () {
                            Navigator.of(context).pop(true);
                          },
                          child: Text('Đăng xuất'),
                        ),
                      ],
                    );
                  },
                ) ??
                false;

            if (confirmLogout) {
              await vm.logout();
              context.go('/opening');
            }
          },
        ),
      ],
    );
  }
}

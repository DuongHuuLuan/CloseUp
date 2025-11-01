import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';

class UtilitySetting extends StatelessWidget {
  const UtilitySetting({super.key});

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    final vm = context.watch<SettingsViewModel>();
    final profile = vm.profile;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Thiết lập tiện ích',
            style: AppFonts.style.titleLarge.normal(context).bold(),
          ),
          const SizedBox(height: 10),
          ListTile(
            leading: Icon(Icons.add, color: color.onSurfaceVariant),
            title: Text(
              'Tiện ích đã cài đặt (${vm.installedPlugins.length})',
              style: AppFonts.style.bodyLarge.normal(context).bold(),
            ),
            onTap: () {
              context.goNamed('installed_plugins');
            },
          ),

          ListTile(
            leading: Icon(Icons.add, color: color.onSurfaceVariant),
            title: Text(
              'Cách thêm tiện ích',
              style: AppFonts.style.bodyLarge.normal(context).bold(),
            ),
            onTap: () {
              context.goNamed('how_to_add_plugin');
            },
          ),

          SwitchListTile(
            value: profile?.enableChain ?? false,
            secondary: Icon(Icons.local_fire_department),
            title: Text(
              'Chuổi trên tiện ích',
              style: AppFonts.style.bodyLarge.normal(context).bold(),
            ),
            onChanged: (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: const Text(
                    'Chưa hiểu cái chuỗi trên tiện ích là cái gì luôn',
                  ),
                ),
              );
            }, // cần có hàm cập nhật được thiết lập từ viewModel
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

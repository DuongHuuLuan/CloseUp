import 'package:flutter/material.dart';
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
              'Thêm tiện ích',
              style: AppFonts.style.bodyLarge.normal(context).bold(),
            ),
            onTap: () {},
          ),

          ListTile(
            leading: Icon(Icons.add, color: color.onSurfaceVariant),
            title: Text(
              'Cách thêm tiện ích',
              style: AppFonts.style.bodyLarge.normal(context).bold(),
            ),
            onTap: () {},
          ),

          SwitchListTile(
            value: profile?.enableChain ?? false,
            secondary: Icon(Icons.local_fire_department),
            title: Text(
              'Chuổi trên tiện ích',
              style: AppFonts.style.bodyLarge.normal(context).bold(),
            ),
            onChanged:
                (value) {}, // cần cso hàm cập nhật được thiết lập từ viewModel
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

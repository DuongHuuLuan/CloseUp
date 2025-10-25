import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';

class UtilitySetting extends StatelessWidget {
  const UtilitySetting({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettingsViewModel>();
    final profile = vm.profile;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Thêm lập tiện ích',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 10),
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text(
              'Thêm tiện ích',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.add),
            title: const Text(
              'Cách thêm tiện ích',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            onTap: () {},
          ),

          SwitchListTile(
            value: profile?.enableChain ?? false,
            secondary: const Icon(Icons.local_fire_department),
            title: const Text(
              'Chuổi trên tiện ích',
              style: TextStyle(fontWeight: FontWeight.bold),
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

import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

class DangerZoneSection extends StatelessWidget {
  const DangerZoneSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<SettingsViewModel>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        const Text(
          'Vùng nguy hiểm',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),

        ListTile(
          leading: const Icon(Icons.delete, color: Colors.red),
          title: const Text(
            'Xóa tài khoản',
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          ),
          onTap: () {
            // Mở dialog xác nhận, sau đó gọi vm.deleteAccount()
          },
        ),

        ListTile(
          leading: const Icon(Icons.logout),
          title: const Text(
            'Đăng xuất',
            style: TextStyle(fontWeight: FontWeight.bold),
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

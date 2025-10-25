import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';

class GeneralSetting extends StatelessWidget {
  const GeneralSetting({super.key});

  void _showEditNameDialog(BuildContext context, SettingsViewModel vm) {
    final firstName = vm.profile?.user.firstName ?? '';
    final lastName = vm.profile?.user.lastName ?? '';

    final firstController = TextEditingController(text: firstName);
    final lastController = TextEditingController(text: lastName);

    showDialog(
      context: context,
      builder: (BuildContext dialogContent) {
        return Consumer<SettingsViewModel>(
          builder: (context, vm, child) {
            return AlertDialog(
              title: const Text('Sửa tên'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: firstController,
                    decoration: const InputDecoration(
                      labelText: 'Tên đệm/Tên gọi',
                    ),
                  ),
                  TextField(
                    controller: lastController,
                    decoration: const InputDecoration(labelText: 'Họ'),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: vm.isUpdating
                      ? null
                      : () => Navigator.pop(context),
                  child: const Text('Hủy'),
                ),
                TextButton(
                  onPressed: vm.isUpdating
                      ? null
                      : () {
                          vm.updateUserName(
                            firstName: firstController.text,
                            lastName: lastController.text,
                          );
                          Navigator.pop(context);
                        },
                  child: Text(vm.isUpdating ? 'Đang lưu...' : 'Lưu'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettingsViewModel>();
    final profile = vm.profile;

    final fullname =
        '${profile?.user.firstName ?? 'Không có'} ${profile?.user.lastName ?? 'Tên'}';
    final email = profile?.email ?? 'Không có email';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tổng quát',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),

        ListTile(
          leading: const Icon(Icons.person),
          title: const Text(
            'Sửa tên',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(fullname),
          onTap: () => _showEditNameDialog(context, vm),
        ),
        ListTile(
          leading: const Icon(Icons.email),
          title: const Text(
            'Thay đổi địa chỉ email',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(email),
          onTap: () {},
        ),
      ],
    );
  }
}

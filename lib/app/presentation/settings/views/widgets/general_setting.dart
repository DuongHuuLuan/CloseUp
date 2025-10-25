import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';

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
    final color = AppThemes.colors(context);
    final vm = context.watch<SettingsViewModel>();
    final profile = vm.profile;

    final fullname =
        '${profile?.user.firstName ?? 'Không có'} ${profile?.user.lastName ?? 'Tên'}';
    final email = profile?.email ?? 'Không có email';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tổng quát',
          style: AppFonts.style.titleLarge.normal(context).bold(),
        ),

        ListTile(
          leading: Icon(Icons.person, color: color.onSurfaceVariant),
          title: Text(
            'Sửa tên',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          subtitle: Text(fullname, style: AppFonts.style.body.variant(context)),
          onTap: () => _showEditNameDialog(context, vm),
        ),
        ListTile(
          leading: Icon(Icons.email, color: color.onSurfaceVariant),
          title: Text(
            'Thay đổi địa chỉ email',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          subtitle: Text(email, style: AppFonts.style.body.variant(context)),
          onTap: () {},
        ),
      ],
    );
  }
}

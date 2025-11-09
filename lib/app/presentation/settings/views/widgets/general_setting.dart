import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';

class GeneralSetting extends StatelessWidget {
  const GeneralSetting({super.key});

  void _showEditNameDialog(BuildContext context, SettingsViewModel vm) {
    final firstName = vm.profile?.firstName ?? '';
    final lastName = vm.profile?.lastName ?? '';

    final firstController = TextEditingController(text: firstName);
    final lastController = TextEditingController(text: lastName);

    showDialog(
      context: context,
      builder: (BuildContext dialogContent) {
        return AlertDialog(
          title: Text('Sửa tên', style: AppFonts.style.title.normal(context)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: firstController,
                decoration: InputDecoration(
                  labelText: 'Tên đệm/Tên gọi',
                  labelStyle: AppFonts.style.bodyLarge
                      .normal(context)
                      .variant(context),
                ),
                style: AppFonts.style.bodyLarge.normal(context),
              ),
              TextField(
                controller: lastController,
                decoration: InputDecoration(
                  labelText: 'Họ',
                  labelStyle: AppFonts.style.bodyLarge
                      .normal(context)
                      .variant(context),
                ),
                style: AppFonts.style.bodyLarge.normal(context),
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: vm.isLoading ? null : () => dialogContent.pop(),
              icon: Text(
                'Hủy',
                style: AppFonts.style.bodyLarge.normal(context),
              ),
            ),
            TextButton(
              onPressed: vm.isLoading
                  ? null
                  : () async {
                      await vm.updateUserName(
                        firstName: firstController.text,
                        lastName: lastController.text,
                      );
                      if (dialogContent.mounted) {
                        dialogContent.pop();
                      }
                    },
              child: Text(
                vm.isLoading ? 'Đang lưu...' : 'Lưu',
                style: vm.isLoading
                    ? AppFonts.style.bodyLarge.normal(context).variant(context)
                    : AppFonts.style.bodyLarge.normal(context).primary(context),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showEditEmailDialog(BuildContext context, SettingsViewModel vm) {
    final email = vm.user?.email ?? '';

    final emailController = TextEditingController(text: email);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Sửa email', style: AppFonts.style.title.normal(context)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  labelStyle: AppFonts.style.bodyLarge
                      .normal(context)
                      .variant(context),
                ),
                style: AppFonts.style.bodyLarge.normal(context),
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: vm.isLoading ? null : () => context.pop(),
              icon: Text(
                'Hủy',
                style: AppFonts.style.bodyLarge.normal(context),
              ),
            ),
            TextButton(
              onPressed: vm.isLoading
                  ? null
                  : () async {
                      await vm.changeEmail(email: emailController.text);
                      if (context.mounted) {
                        context.pop();
                      }
                    },
              child: Text(
                vm.isLoading ? 'Đang lưu...' : 'Lưu',
                style: vm.isLoading
                    ? AppFonts.style.bodyLarge.normal(context).variant(context)
                    : AppFonts.style.bodyLarge.normal(context).primary(context),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    final vm = context.watch<SettingsViewModel>();

    final fullname =
        '${vm.profile?.firstName ?? 'Không có'} ${vm.profile?.lastName ?? 'Tên'}';
    final email = vm.user?.email ?? 'Không có email';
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
          onTap: () {
            _showEditEmailDialog(context, vm);
          },
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';

class GeneralSetting extends StatelessWidget {
  const GeneralSetting({super.key});

  void _showEditNameDialog(BuildContext context, SettingsViewModel vm) {
    // final firstName = vm.profile?.user.firstName ?? '';
    // final lastName = vm.profile?.user.lastName ?? '';

    // final firstController = TextEditingController(text: firstName);
    // final lastController = TextEditingController(text: lastName);

    // showDialog(
    //   context: context,
    //   builder: (BuildContext dialogContent) {
    //     return AlertDialog(
    //       title: Text(
    //         'Sửa tên',
    //         style: AppFonts.style.title.normal(dialogContent).bold(),
    //       ),
    //       content: Column(
    //         mainAxisSize: MainAxisSize.min,
    //         children: [
    //           TextField(
    //             controller: firstController,
    //             decoration: InputDecoration(
    //               labelText: 'Tên đệm/Tên gọi',
    //               labelStyle: AppFonts.style.body.variant(dialogContent),
    //             ),
    //             style: AppFonts.style.bodyLarge.normal(dialogContent),
    //           ),
    //           TextField(
    //             controller: lastController,
    //             decoration: InputDecoration(
    //               labelText: 'Họ',
    //               labelStyle: AppFonts.style.body.variant(dialogContent),
    //             ),
    //             style: AppFonts.style.bodyLarge.normal(dialogContent),
    //           ),
    //         ],
    //       ),
    //       actions: [
    //         TextButton(
    //           onPressed: context.read<SettingsViewModel>().isUpdating
    //               ? null
    //               : () => Navigator.pop(dialogContent),
    //           child: Text(
    //             'Hủy',
    //             style: AppFonts.style.bodyLarge.normal(dialogContent),
    //           ),
    //         ),
    //         Consumer<SettingsViewModel>(
    //           builder: (context, vm, child) {
    //             return TextButton(
    //               onPressed: vm.isUpdating
    //                   ? null
    //                   : () async {
    //                       await vm.updateUserName(
    //                         firstName: firstController.text,
    //                         lastName: lastController.text,
    //                       );
    //                       if (context.mounted) {
    //                         Navigator.pop(context);
    //                       }
    //                     },
    //               child: Text(
    //                 vm.isUpdating ? 'Đang lưu...' : 'Lưu',
    //                 style: vm.isUpdating
    //                     ? AppFonts.style.bodyLarge.variant(context)
    //                     : AppFonts.style.bodyLarge.primary(context).bold(),
    //               ),
    //             );
    //           },
    //         ),
    //       ],
    //     );
    //   },
    // );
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

        const SizedBox(height: 10),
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

// ignore_for_file: no_leading_underscores_for_local_identifiers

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
                      await vm.updateName(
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
    final newEmailController = TextEditingController();
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(
            'Gửi yêu cầu thay đổi email',
            style: AppFonts.style.title.normal(dialogContext),
          ),
          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: emailController,
                  readOnly: true,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email hiện tại',
                    labelStyle: AppFonts.style.bodyLarge
                        .normal(dialogContext)
                        .variant(dialogContext),
                  ),
                  style: AppFonts.style.bodyLarge.normal(dialogContext),
                ),

                const SizedBox(height: 10),
                TextFormField(
                  controller: newEmailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null ||
                        !value.contains('@') ||
                        value.isEmpty) {
                      return 'Địa chỉ email không hợp lệ!';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Nhập Email mới',
                    labelStyle: AppFonts.style.bodyLarge
                        .normal(dialogContext)
                        .variant(dialogContext),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            IconButton(
              onPressed: vm.isLoading ? null : () => dialogContext.pop(),
              icon: Text(
                'Hủy',
                style: AppFonts.style.bodyLarge.normal(dialogContext),
              ),
            ),
            TextButton(
              onPressed: vm.isLoading
                  ? null
                  : () async {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      }
                      try {
                        await vm.updateEmail(email: newEmailController.text);
                        if (dialogContext.mounted) {
                          dialogContext.pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                ' Yêu cầu đã được gửi! Vui lòng kiểm tra hộp thư đến (${newEmailController.text}) để xác nhận.',
                              ),
                              backgroundColor: AppThemes.colors(
                                context,
                              ).primary,
                            ),
                          );
                        }
                      } catch (e) {
                        if (dialogContext.mounted) {
                          dialogContext.pop();
                          String errorMessage = 'Đã xảy ra lỗi không xác định.';
                          if (e.toString().contains('Email không hợp lệ')) {
                            errorMessage =
                                'Email không hợp lệ hoặc đã được sử dụng.';
                          } else if (e.toString().contains('Lỗi Mạng')) {
                            errorMessage = 'Không có kết nối mạng.';
                          }

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Lỗi: $errorMessage'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      }
                    },
              child: Text(
                vm.isLoading ? 'Đang lưu...' : 'Gửi Yêu Cầu',
                style: vm.isLoading
                    ? AppFonts.style.bodyLarge
                          .normal(dialogContext)
                          .variant(dialogContext)
                    : AppFonts.style.bodyLarge
                          .normal(dialogContext)
                          .primary(dialogContext),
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

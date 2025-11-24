// ignore_for_file: unnecessary_brace_in_string_interps, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';

class DangerZoneSection extends StatelessWidget {
  const DangerZoneSection({super.key});

  void _showEditEmailDialog(BuildContext context, SettingsViewModel vm) {
    final email = vm.user?.email ?? '';

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(
            'Gửi yêu cầu đặt lại mật khẩu',
            style: AppFonts.style.title.normal(dialogContext),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Chúng tôi sẽ gửi liên kết đặt lại mật khẩu đến địa chỉ email hiện tại của bạn:',
                style: AppFonts.style.bodyLarge
                    .normal(dialogContext)
                    .variant(dialogContext),
              ),
              const SizedBox(height: 10),
              // Hiển thị email hiện tại
              Text(
                email,
                style: AppFonts.style.bodyLarge.normal(dialogContext).bold(),
              ),
            ],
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
                      try {
                        await vm.changePassword(email);
                        if (dialogContext.mounted) {
                          dialogContext.pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                ' Yêu cầu đã được gửi! Vui lòng kiểm tra hộp thư đến (${email}) để xác nhận.',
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
          leading: Icon(Icons.lock_reset, color: color.onSurfaceVariant),
          title: Text(
            'Đổi mật khẩu',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          onTap: () {
            return _showEditEmailDialog(context, vm);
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

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';

class VisiblePage extends StatelessWidget {
  const VisiblePage({super.key});

  void _showEditUsernameDialog(BuildContext context, SettingsViewModel vm) {
    final username = vm.profile?.username ?? '';
    final usernameController = TextEditingController(text: username);

    showDialog(
      context: context,
      builder: (BuildContext dialogContent) {
        return AlertDialog(
          title: Text(
            'Sửa tên người dùng',
            style: AppFonts.style.title.normal(context),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  labelText: 'Tên người dùng',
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
                      await vm.updateUsername(
                        username: usernameController.text,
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

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Hiển thị tài khoản',
          style: AppFonts.style.headlineLarge.normal(context).bold(),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Selector<SettingsViewModel, Profile?>(
        selector: (_, viewModel) => viewModel.profile,
        builder: (context, profile, child) {
          final vm = context.read<SettingsViewModel>();
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextButton(
                onPressed: () => _showEditUsernameDialog(context, vm),
                style: TextButton.styleFrom(
                  padding: EdgeInsetsGeometry.zero,
                  alignment: Alignment.centerLeft,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Tên người dùng',
                        style: AppFonts.style.titleLarge.normal(context),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Text(
                      profile?.username ?? 'Chưa đặt tên',
                      style: AppFonts.style.titleLarge.variant(context),
                    ),
                    Icon(
                      Icons.chevron_right,
                      color: color.onSurfaceVariant,
                      size: 30,
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Cho phép bạn bè thêm tôi qua tên người dùng',
                      style: AppFonts.style.titleLarge.normal(context),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Switch(
                    value: profile?.visible ?? false,
                    onChanged: (newValue) {
                      vm.changeVisible(newValue);
                    },
                    activeColor: color.primary,
                    inactiveThumbColor: color.onSurfaceVariant,
                    inactiveTrackColor: color.surface,
                  ),
                ],
              ),

              const SizedBox(height: 15),
              Text(
                'Khi tắt, những người dùng CloseUp khác sẽ không thể tìm thấy tài khoản của bạn bằng tên người dùng hoặc thêm bạn qua closeup.app/invite',
                style: AppFonts.style.bodyLarge
                    .normal(context)
                    .variant(context),
              ),
              const SizedBox(height: 20),
              Text(
                'Thay vào đó, chỉ những người đã lưu bạn trong Danh bạ của họ hoặc bạn đã chia sẻ một liên kết thư mời mới với họ sẽ có thể gửi cho bạn yêu cầu kết bạn.',
                style: AppFonts.style.bodyLarge
                    .normal(context)
                    .variant(context),
              ),
            ],
          );
        },
      ),
    );
  }
}

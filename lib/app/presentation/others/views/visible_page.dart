import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';

class VisiblePage extends StatelessWidget {
  const VisiblePage({super.key});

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
      body: Selector<SettingsViewModel, bool>(
        selector: (_, viewModel) => viewModel.profile?.visible ?? false,
        builder: (context, isVisible, child) {
          final vm = context.read<SettingsViewModel>();
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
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
                    value: isVisible,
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
                'Khi tắt, những người dùng CloseUp khác sẽ không thể tìm thấy tài khaorn của bạn bằng tên người dùng hoặc thêm bạn qua closeup.cam/kanic.',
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

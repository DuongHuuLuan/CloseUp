import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/others/plugin/widget/how_to_step_tile.dart';

class HowToAddPlugin extends StatelessWidget {
  const HowToAddPlugin({super.key});

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cách thêm tiện ích',
          style: AppFonts.style.headlineLarge
              .normal(context)
              .primary(context)
              .bold(),
        ),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back, color: color.onSurfaceVariant),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const HowToStepTile(
            number: 1,
            title: 'Truy cập Kho Tiện ích (Explore)',
            content:
                'Từ màn hình Cài đặt, chọn mục **"Thêm tiện ích"** để mở Kho Tiện ích.',
          ),
          const Divider(),
          const HowToStepTile(
            number: 2,
            title: 'Tìm kiếm Tiện ích',
            content:
                'Bạn có thể sử dụng thanh tìm kiếm để tìm theo tên hoặc sử dụng Dropdown để lọc theo danh mục (Filter, AI, Sticker, Effect).',
          ),
          const Divider(),
          const HowToStepTile(
            number: 3,
            title: 'Cài đặt Tiện ích',
            content:
                'Nhấn vào nút **"Cài đặt"** bên cạnh tiện ích bạn muốn thêm. Tiện ích sẽ được tự động kích hoạt và thêm vào danh sách Tiện ích đã cài đặt của bạn.',
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () {
              context.go('/plugin');
            },
            child: Text(
              'Bắt đầu thêm tiện ích ngay',
              style: AppFonts.style.bodyLarge.normal(context).bold(),
            ),
          ),
        ],
      ),
    );
  }
}

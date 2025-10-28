import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';

class OpenSourceLicensesPage extends StatelessWidget {
  const OpenSourceLicensesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GIẤY PHÉP MÃ NGUỒN MỞ'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('GIẤY PHÉP MÃ NGUỒN MỞ', style: AppFonts.style.headline),
              const SizedBox(height: 12),
              Text(
                'Ứng dụng này được phát triển dựa trên các thư viện mã nguồn mở. '
                'Chúng tôi xin chân thành cảm ơn cộng đồng lập trình viên đã đóng góp và duy trì những công cụ này. '
                'Dưới đây là danh sách các thư viện được sử dụng và giấy phép đi kèm.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('1. Flutter', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Giấy phép: BSD 3-Clause License\n'
                'Flutter là bộ công cụ giao diện người dùng mã nguồn mở do Google phát triển, '
                'cho phép xây dựng ứng dụng đa nền tảng từ một cơ sở mã duy nhất.\n\n'
                'Bản quyền © 2013 The Flutter Authors. '
                'Có thể xem toàn bộ giấy phép tại: https://flutter.dev',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('2. Provider', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Giấy phép: MIT License\n'
                'Provider là thư viện quản lý trạng thái chính thức được khuyến nghị cho Flutter. '
                'Giúp chia sẻ dữ liệu giữa các widget một cách đơn giản và hiệu quả.\n\n'
                'Bản quyền © Remi Rousselet.\n'
                'Xem chi tiết: https://pub.dev/packages/provider/license',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('3. Dio', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Giấy phép: MIT License\n'
                'Dio là thư viện HTTP client mạnh mẽ cho Dart/Flutter, '
                'hỗ trợ interceptors, timeout, FormData, và upload/download tệp.\n\n'
                'Bản quyền © 2019 FlutterChina.\n'
                'Xem chi tiết: https://pub.dev/packages/dio/license',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('4. Các thư viện khác', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Ngoài các thư viện trên, ứng dụng có thể sử dụng thêm các gói phụ trợ nhỏ khác '
                '(ví dụ: shared_preferences, path_provider, hoặc cupertino_icons). '
                'Mọi thư viện đều tuân theo các giấy phép mã nguồn mở hợp lệ trên pub.dev.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 32),
              Center(
                child: Text(
                  '© 2025 Locket Clone. Tất cả các quyền được bảo lưu.\n'
                  'Mã nguồn mở là nền tảng giúp công nghệ phát triển bền vững.',
                  style: AppFonts.style.bodySmall.variant(context),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Chính sách bảo mật"),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CHÍNH SÁCH BẢO MẬT',
                style: AppFonts.style.headline.normal(context),
              ),
              const SizedBox(height: 10),
              Text(
                'Chúng tôi tôn trọng và bảo vệ quyền riêng tư của người dùng. '
                'Chính sách này giải thích cách chúng tôi thu thập, sử dụng, và bảo vệ thông tin cá nhân của bạn khi sử dụng ứng dụng.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),
              const SizedBox(height: 24),
              Text(
                '1. Thông tin chúng tôi thu thập',
                style: AppFonts.style.titleLarge.bold(),
              ),
              const SizedBox(height: 8),
              Text(
                '- Thông tin tài khoản: Bao gồm họ tên, địa chỉ email, ảnh đại diện (nếu có).\n'
                '- Dữ liệu hoạt động: Như bài đăng, hình ảnh, bình luận hoặc tin nhắn bạn gửi trong ứng dụng.\n'
                '- Thông tin thiết bị: bao gồm loại thiết bị, hệ điều hành, địa chỉ IP, và ngôn ngữ hệ thống.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),
              const SizedBox(height: 24),
              Text(
                '2. Cách chúng tôi sử dụng thông tin',
                style: AppFonts.style.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                '- Cung cấp và cải thiện dịch vụ.\n'
                '- Cá nhân hóa trải nghiệm người dùng.\n'
                '- Liên hệ khi cần hỗ trợ hoặc thông báo cập nhật.\n'
                '- Đảm bảo an toàn tài khoản và ngăn chặn hành vi gian lận.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),
              const SizedBox(height: 24),
              Text('3. Chia sẻ thông tin', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Chúng tôi không chia sẻ thông tin cá nhân của bạn với bên thứ ba, '
                'trừ khi được bạn đồng ý hoặc khi pháp luật yêu cầu.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('4. Quyền của người dùng', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Bạn có quyền:\n'
                '- Xem, chỉnh sửa hoặc xóa dữ liệu cá nhân của mình.\n'
                '- Thu hồi sự đồng ý đối với việc xử lý dữ liệu.\n'
                '- Gửi yêu cầu qua phần “Liên hệ hỗ trợ” trong ứng dụng.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('5. Bảo mật dữ liệu', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Chúng tôi áp dụng các biện pháp kỹ thuật và tổ chức phù hợp để '
                'bảo vệ dữ liệu của bạn khỏi truy cập trái phép, mất mát hoặc lạm dụng.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('6. Cập nhật chính sách', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Chính sách này có thể được cập nhật theo thời gian. '
                'Mọi thay đổi sẽ được thông báo trong ứng dụng hoặc qua email (nếu cần).',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('7. Liên hệ', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Nếu bạn có bất kỳ câu hỏi hoặc góp ý nào về chính sách bảo mật, '
                'vui lòng liên hệ với chúng tôi qua email: support@yourapp.com',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 32),
              Center(
                child: Text(
                  '© 2025 Locket Clone. Tất cả các quyền được bảo lưu.',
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

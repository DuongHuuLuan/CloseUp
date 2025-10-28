import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';

class TermsOfUsePage extends StatelessWidget {
  const TermsOfUsePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Điều khoản sử dụng'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ĐIỀU KHOẢN SỬ DỤNG', style: AppFonts.style.headline),
              const SizedBox(height: 12),
              Text(
                'Vui lòng đọc kỹ các điều khoản dưới đây trước khi sử dụng ứng dụng. '
                'Khi bạn truy cập hoặc sử dụng ứng dụng, bạn đồng ý tuân thủ toàn bộ các điều khoản được nêu trong tài liệu này.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('1. Chấp nhận điều khoản', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Bằng cách sử dụng ứng dụng, bạn xác nhận rằng mình đã đọc, hiểu và đồng ý với các điều khoản này. '
                'Nếu bạn không đồng ý, vui lòng ngừng sử dụng ứng dụng ngay lập tức.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('2. Mục đích sử dụng', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Ứng dụng được thiết kế nhằm cung cấp không gian chia sẻ hình ảnh và kết nối bạn bè. '
                'Người dùng có trách nhiệm sử dụng ứng dụng đúng mục đích, không vi phạm pháp luật hoặc xâm phạm quyền riêng tư của người khác.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('3. Nội dung bị cấm', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                '- Chia sẻ nội dung phản cảm, bạo lực hoặc vi phạm thuần phong mỹ tục.\n'
                '- Đăng tải thông tin sai lệch, xúc phạm, hoặc bôi nhọ người khác.\n'
                '- Lạm dụng ứng dụng cho mục đích quảng cáo, lừa đảo hoặc gây hại.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text(
                '4. Quyền sở hữu nội dung',
                style: AppFonts.style.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Mọi nội dung bạn đăng tải (hình ảnh, bài viết, bình luận,...) vẫn thuộc quyền sở hữu của bạn. '
                'Tuy nhiên, bằng việc đăng tải, bạn cho phép chúng tôi được quyền hiển thị, lưu trữ và xử lý nội dung đó '
                'để vận hành dịch vụ theo chính sách bảo mật.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text(
                '5. Trách nhiệm của người dùng',
                style: AppFonts.style.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Bạn chịu hoàn toàn trách nhiệm về nội dung mình chia sẻ. '
                'Chúng tôi không chịu trách nhiệm đối với bất kỳ thiệt hại hoặc tranh chấp nào phát sinh '
                'từ hành động của người dùng trong quá trình sử dụng ứng dụng.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('6. Giới hạn trách nhiệm', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Chúng tôi luôn nỗ lực cung cấp dịch vụ ổn định, nhưng không đảm bảo ứng dụng sẽ không có lỗi '
                'hoặc gián đoạn. Trong mọi trường hợp, chúng tôi không chịu trách nhiệm với các thiệt hại '
                'gián tiếp hoặc mất mát dữ liệu do việc sử dụng ứng dụng.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('7. Sửa đổi điều khoản', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Chúng tôi có thể cập nhật hoặc thay đổi các điều khoản này bất kỳ lúc nào. '
                'Người dùng sẽ được thông báo khi có thay đổi, và việc tiếp tục sử dụng ứng dụng đồng nghĩa '
                'với việc bạn chấp nhận các điều khoản mới.',
                style: AppFonts.style.bodyLarge.normal(context),
              ),

              const SizedBox(height: 24),
              Text('8. Liên hệ', style: AppFonts.style.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Nếu bạn có bất kỳ câu hỏi hoặc góp ý nào liên quan đến điều khoản sử dụng, '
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

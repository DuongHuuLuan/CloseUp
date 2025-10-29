import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/others/faq/views/widgets/faq_footer.dart';
import 'package:locket_clone/app/presentation/others/faq/views/widgets/faq_search.dart';
import 'package:locket_clone/app/presentation/others/faq/views/widgets/faq_title.dart';
import 'package:url_launcher/url_launcher.dart';

class FaqPage extends StatefulWidget {
  const FaqPage({super.key});

  @override
  State<FaqPage> createState() => _FaqPageState();
}

class _FaqPageState extends State<FaqPage> {
  final String _supportEmail = 'support@gmail.com';
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  final List<Map<String, String>> _faqs = [
    {
      'q': 'Locket Clone hoạt động như thế nào?',
      'a':
          'Locket Clone cho phép bạn gửi ảnh trực tiếp đến widget của bạn bè trong danh sách kết nối. Ảnh sẽ xuất hiện trên màn hình chính của họ thông qua widget mà không cần mở app.',
    },
    {
      'q': 'Làm sao để kết nối với bạn bè?',
      'a':
          'Bạn có thể gửi lời mời qua mã kết nối hoặc danh bạ. Khi họ chấp nhận, hai bên sẽ tự động có thể gửi ảnh cho nhau.',
    },
    {
      'q': 'Ứng dụng lưu ảnh của tôi ở đâu?',
      'a':
          'Ảnh được lưu tạm thời trên máy chủ để đồng bộ và được mã hóa khi lưu trữ. Bạn có thể xóa ảnh khỏi lịch sử chia sẻ bất kỳ lúc nào.',
    },
    {
      'q': 'Tôi quên mật khẩu, làm sao đăng nhập?',
      'a':
          'Chọn "Quên mật khẩu" ở màn hình đăng nhập, nhập email đã đăng ký để nhận đường dẫn đặt lại mật khẩu.',
    },
    {
      'q': 'Tôi có thể chặn ai đó không?',
      'a':
          'Có. Vào trang thông tin người dùng > Chặn (Block). Người bị chặn sẽ không thể gửi ảnh hoặc xem widget của bạn.',
    },
    {
      'q': 'Ứng dụng có thu phí không?',
      'a':
          'Phiên bản cơ bản là miễn phí. Một số tính năng cao cấp (ví dụ: lưu trữ không giới hạn, theme đặc biệt) có thể yêu cầu đăng ký trả phí.',
    },
    {
      'q': 'Tôi gặp lỗi khi gửi ảnh, phải làm sao?',
      'a':
          'Thử kiểm tra kết nối mạng, cập nhật app lên phiên bản mới nhất hoặc khởi động lại ứng dụng. Nếu vẫn lỗi, hãy báo lỗi kèm mô tả và ảnh màn hình qua email hỗ trợ.',
    },
    {
      'q': 'Làm sao yêu cầu xóa tất cả dữ liệu của tôi?',
      'a':
          'Gửi yêu cầu xóa dữ liệu qua email hỗ trợ hoặc vào Cài đặt > Quản lý tài khoản > Xóa tài khoản. Chúng tôi sẽ xử lý và phản hồi trong thời gian hợp lý.',
    },
  ];

  List<Map<String, String>> get _filteredFaqs {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _faqs;
    return _faqs.where((element) {
      return element['q']!.toLowerCase().contains(q) ||
          element['a']!.toLowerCase().contains(q);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _copySupporEmail() async {
    await Clipboard.setData(ClipboardData(text: _supportEmail));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đã sao chép email hỗ trợ: $_supportEmail')),
      );
    }
  }

  void _reportBug() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: _supportEmail,
      query: encodeQueryParameters(<String, String>{
        'subject': '[BÁO LỖI] Vấn đề cần hỗ trợ - Locket Clone',
        'body':
            'Mô tả chi tiết lỗi bạn gặp phải:\n\n'
            '1. Lỗi xảy ra khi nào/ở đâu:\n'
            '2. Các bước để tái hiện lỗi (nếu có):\n'
            '3. Ảnh màn hình/Video (Nếu có):\n'
            '----------------------------------------\n'
            'Thông tin thiết bị:\n'
            ' Phiên bản App: [Vui lòng điền phiên bản]\n',
      }),
    );

    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Không thể mở ứng dụng email. Vui lòng gửi trực tiếp đến support@gmail.com',
            ),
          ),
        );
      }
    }
  }

  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map(
          (e) =>
              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
        )
        .join('&');
  }

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    final bg = color.surface;
    final textColor = color.onSurface;
    final caption = color.onSurfaceVariant;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'FAQ - câu hỏi thường gặp',
          style: AppFonts.style.title.normal(context),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              FaqSearch(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    '${_filteredFaqs.length} kết quả ',
                    style: AppFonts.style.label
                        .normal(context)
                        .copyWith(color: caption),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    icon: Icon(Icons.mail_outline),
                    onPressed: _copySupporEmail,
                    label: Text(
                      'Liên hệ hỗ trợ',
                      style: AppFonts.style.label.normal(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Expanded(
                child: _filteredFaqs.isEmpty
                    ? Center(
                        child: Text(
                          'Không tìm thấy kết quả phù hợp.',
                          style: AppFonts.style.body.normal(context),
                        ),
                      )
                    : ListView.builder(
                        itemCount: _filteredFaqs.length,
                        itemBuilder: (context, index) {
                          final item = _filteredFaqs[index];
                          return FaqTitle(
                            question: item['q']!,
                            answer: item['a']!,
                          );
                        },
                      ),
              ),
              const SizedBox(height: 8),
              Divider(color: caption),
              FaqFooter(onEmail: _copySupporEmail, onReport: _reportBug),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class FaqViewModel extends ChangeNotifier {
  final String supportEmail = 'support@gmail.com';
  String _query = '';

  final List<Map<String, String>> _faqs = const [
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

  List<Map<String, String>> get filteredFaqs {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _faqs;
    return _faqs.where((element) {
      return element['q']!.toLowerCase().contains(q) ||
          element['a']!.toLowerCase().contains(q);
    }).toList();
  }

  void updateQuery(String newQuery) {
    if (_query != newQuery) {
      _query = newQuery;
      notifyListeners();
    }
  }

  Future<void> copySupportEmail() async {
    await Clipboard.setData(ClipboardData(text: supportEmail));
  }

  Future<void> reportBug() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: supportEmail,
      query: _encodeQueryParameters(<String, String>{
        'subject': '[BÁO LỖI] Vấn đề cần hỗ trợ - Locket Clone',
        'body':
            'Mô tả chi tiết lỗi bạn gặp phải:\n\n1. Lỗi xảy ra khi nào/ở đâu:\n2. Các bước để tái hiện lỗi (nếu có):\n3. Ảnh màn hình/Video (Nếu có):\n----------------------------------------\nThông tin thiết bị:\n Phiên bản App: [Vui lòng điền phiên bản]\n',
      }),
    );
    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    } else {
      // Trong trường hợp không mở được (lỗi "component name is null" hoặc
      // không có ứng dụng email), lỗi sẽ được xử lý trong View.
    }
  }

  String? _encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map(
          (e) =>
              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
        )
        .join('&');
  }

  @override
  void dispose() {
    super.dispose();
  }
}

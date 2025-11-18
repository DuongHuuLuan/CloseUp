// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

/// Chia sẻ link mời bạn bè
Future<void> shareToApp(String appName, {required BuildContext context}) async {
  const String appLink = 'https://closeup.app/invite';
  const String message =
      'Hãy tham gia CloseUp cùng mình nhé! Tải app tại: $appLink';

  try {
    // ĐÚNG: Dùng Share.share() — đây là API duy nhất còn hoạt động
    await Share.share(message, subject: 'Mời bạn tham gia CloseUp');

    // Không cần check result → hiển thị thông báo thành công
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Đã mở chia sẻ $appName!')));
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Lỗi: Không thể chia sẻ')));
  }
}

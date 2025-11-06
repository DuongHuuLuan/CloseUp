import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/presentation/others/logs/views/widget/log_content.dart';

class LogPage extends StatelessWidget {
  const LogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lịch Sử Cập Nhật', style: AppFonts.style.headline.bold()),
        elevation: 0,
      ),
      body: const LogContent(),
    );
  }
}

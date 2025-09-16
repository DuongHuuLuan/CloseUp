import 'package:flutter/material.dart';
import 'package:locket_clone/shared/styles/fonts.dart';

class ChatRoomPage extends StatelessWidget {
  final String userId;

  const ChatRoomPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(userId, style: AppFonts.style.display.normal(context)),
    );
  }
}

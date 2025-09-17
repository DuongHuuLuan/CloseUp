import 'package:flutter/material.dart';
import 'package:locket_clone/features/chat/models/chat_item.dart';
import 'package:locket_clone/features/chat/views/widgets/chat_list.dart';
import 'package:locket_clone/core/styles/fonts.dart';
import 'package:locket_clone/core/constants/strings.dart';

class ChatPage extends StatelessWidget {
  ChatPage({super.key});

  final List<ChatItem> chats = [
    ChatItem(userId: '1', name: "Đào Lửa"),
    ChatItem(
      userId: '2',
      name: "Đạo Đức",
      status: ChatStatus(
        lastMessage: 'What???',
        lastTime: DateTime(2025, 9, 16),
        unread: true,
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.chatPageTitle,
          style: AppFonts.style.headlineSmall.normal(context),
        ),
      ),
      body: ChatList(chats: chats),
    );
  }
}

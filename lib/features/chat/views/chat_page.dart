import 'package:flutter/material.dart';
import 'package:locket_clone/features/chat/views/widgets/chat_list.dart';
import 'package:locket_clone/core/styles/fonts.dart';
import 'package:locket_clone/core/constants/strings.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.chatPageTitle,
          style: AppFonts.style.headlineSmall.normal(context),
        ),
      ),
      body: ChatList(),
    );
  }
}

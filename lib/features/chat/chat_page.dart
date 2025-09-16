import 'package:flutter/material.dart';
import 'package:locket_clone/features/chat/presentation/views/widgets/chat_list.dart';
import 'package:locket_clone/shared/styles/fonts.dart';
import 'package:locket_clone/shared/styles/strings.dart';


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

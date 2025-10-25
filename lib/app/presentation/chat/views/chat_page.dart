import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/conversation_repo.dart';
import 'package:locket_clone/app/presentation/chat/viewmodels/conversation_vm.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/chat_list.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/constants/strings.dart';
import 'package:provider/provider.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<StatefulWidget> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.chatPageTitle,
          style: AppFonts.style.headlineSmall.normal(context),
        ),
      ),
      body: Selector<ConversationViewModel, List<ConversationItem>>(
        selector: (context, vm) => vm.chats,
        builder: (context, chats, child) {
          return ChatList(chats: chats);
        },
      ),
    );
  }
}

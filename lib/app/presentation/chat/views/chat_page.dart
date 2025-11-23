import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/presentation/chat/viewmodels/chat_vm.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/chat_list.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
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
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        title: Text(
          'Tin Nhắn',
          style: AppFonts.style.headlineSmall.normal(context),
        ),
      ),
      body: Selector<ChatViewModel, List<ConversationItem>>(
        selector: (context, vm) => vm.chats,
        builder: (context, chats, child) {
          return ChatList(chats: chats);
        },
      ),
    );
  }
}

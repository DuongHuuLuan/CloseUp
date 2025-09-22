import 'package:flutter/material.dart';
import 'package:locket_clone/features/chat/test/test_chat_repo_impl.dart';
import 'package:locket_clone/features/chat/viewmodels/chat_vm.dart';
import 'package:locket_clone/features/chat/views/widgets/chat_list.dart';
import 'package:locket_clone/core/styles/fonts.dart';
import 'package:locket_clone/core/constants/strings.dart';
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
    return ChangeNotifierProvider(
      create: (_) => ChatViewModel(TestChatRepoImpl())..loadChats(),
      child: Consumer<ChatViewModel>(
        builder: (context, vm, child) {
          return Scaffold(
            appBar: AppBar(
              title: Text(
                AppStrings.chatPageTitle,
                style: AppFonts.style.headlineSmall.normal(context),
              ),
            ),
            body: ChatList(chats: vm.chats),
          );
        },
      ),
    );
  }
}

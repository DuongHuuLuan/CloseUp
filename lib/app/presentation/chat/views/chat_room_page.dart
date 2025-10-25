import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/friend_repo.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/chat_info.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/chat_input.dart';
import 'package:locket_clone/app/presentation/chat/viewmodels/message_vm.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/message_list.dart';
import 'package:provider/provider.dart';

class ChatRoomPage extends StatefulWidget {
  const ChatRoomPage({super.key});
  @override
  State<ChatRoomPage> createState() => _ChatRoomPageState();
}

class _ChatRoomPageState extends State<ChatRoomPage> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<MessageViewModel>(context, listen: false);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Selector<MessageViewModel, FriendItem?>(
          selector: (context, vm) => vm.friend,
          builder: (context, partner, child) {
            return partner == null
                ? const SizedBox.shrink()
                : ChatInfo(partner: partner);
          },
        ),
      ),
      body: Selector<MessageViewModel, (FriendItem?, List<MessageItem>)>(
        selector: (context, vm) => (vm.friend, vm.messages),
        builder: (context, data, child) {
          final partner = data.$1;
          final messages = data.$2;
          return partner == null
              ? const SizedBox.shrink()
              : MessageList(partner: partner, messages: messages);
        },
      ),
      bottomNavigationBar: Selector<MessageViewModel, List<MessageItem>>(
        selector: (context, vm) => vm.messages,
        builder: (context, messages, child) {
          return messages.isEmpty
              ? const SizedBox.shrink()
              : ChatInput(onSend: (text) async => await vm.sendMessage(text));
        },
      ),
    );
  }
}

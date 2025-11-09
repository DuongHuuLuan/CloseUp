import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/conversation_info.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/conversation_input.dart';
import 'package:locket_clone/app/presentation/chat/viewmodels/conversation_vm.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/message_list.dart';
import 'package:provider/provider.dart';

class ConversationPage extends StatefulWidget {
  const ConversationPage({super.key});
  @override
  State<ConversationPage> createState() => _ConversationPageState();
}

class _ConversationPageState extends State<ConversationPage> {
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
    final vm = Provider.of<ConversationViewModel>(context, listen: false);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Selector<ConversationViewModel, Profile?>(
          selector: (context, vm) => vm.partner,
          builder: (context, partner, child) {
            return partner == null
                ? const SizedBox.shrink()
                : ConversationInfo(partner: partner);
          },
        ),
      ),
      body: Selector<ConversationViewModel, (Profile?, List<MessageItem>)>(
        selector: (context, vm) => (vm.partner, vm.messages),
        builder: (context, data, child) {
          final partner = data.$1;
          final messages = data.$2;
          return partner == null
              ? const SizedBox.shrink()
              : MessageList(partner: partner, messages: messages);
        },
      ),
      bottomNavigationBar: Selector<ConversationViewModel, List<MessageItem>>(
        selector: (context, vm) => vm.messages,
        builder: (context, messages, child) {
          // return messages.isEmpty
          //     ? const SizedBox.shrink()
          //     : ChatInput(onSend: (text) async => await vm.sendMessage(text));
          return ConversationInput(
            onSend: (text) async => await vm.sendMessage(text),
          );
        },
      ),
    );
  }
}

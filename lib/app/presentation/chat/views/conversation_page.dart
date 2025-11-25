import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:keyboard_height_plugin/keyboard_height_plugin.dart';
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
  late final KeyboardHeightPlugin _keyboardHeightPlugin;
  double _keyboardHeight = 0;

  @override
  void initState() {
    super.initState();
    _keyboardHeightPlugin = KeyboardHeightPlugin();

    _keyboardHeightPlugin.onKeyboardHeightChanged((double height) {
      setState(() {
        _keyboardHeight = height;
      });
    });
  }

  @override
  void dispose() {
    _keyboardHeightPlugin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ConversationViewModel>(context, listen: false);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        title: Selector<ConversationViewModel, Profile?>(
          selector: (context, vm) => vm.partner,
          builder: (context, partner, child) {
            return partner == null
                ? const SizedBox.shrink()
                : ConversationInfo(partner: partner);
          },
        ),
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: _keyboardHeight > 0 ? _keyboardHeight + 16 : 0,
          ),
          child: Column(
            children: [
              Expanded(
                child:
                    Selector<
                      ConversationViewModel,
                      (Profile?, List<MessageItem>)
                    >(
                      selector: (context, vm) => (vm.partner, vm.messages),
                      builder: (context, data, child) {
                        final partner = data.$1;
                        final messages = data.$2;
                        return partner == null
                            ? const SizedBox.shrink()
                            : MessageList(
                                partner: partner,
                                messages: messages,
                                onReact: (item, emoji) async {
                                  await vm.sendEmoji(item.message, emoji);
                                },
                                onRecall: (item) async {
                                  await vm.recallMessage(item.message);
                                },
                              );
                      },
                    ),
              ),
              Selector<ConversationViewModel, bool>(
                selector: (context, vm) => vm.messages.isNotEmpty,
                builder: (context, hasMessages, child) {
                  return hasMessages
                      ? ConversationInput(
                          onSend: (text) async => vm.sendMessage(text),
                        )
                      : const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

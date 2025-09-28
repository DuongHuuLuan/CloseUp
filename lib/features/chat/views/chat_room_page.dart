import 'package:flutter/material.dart';
import 'package:locket_clone/core/constants/strings.dart';
import 'package:locket_clone/core/styles/themes.dart';
import 'package:locket_clone/core/widgets/custom_avatar.dart';
import 'package:locket_clone/features/chat/entities/conversation.dart';
import 'package:locket_clone/features/chat/entities/message.dart';
import 'package:locket_clone/features/chat/viewmodels/message_vm.dart';
import 'package:locket_clone/features/chat/views/widgets/message_list.dart';
import 'package:locket_clone/core/styles/fonts.dart';
import 'package:provider/provider.dart';

class ChatRoomPage extends StatefulWidget {
  const ChatRoomPage({super.key});
  @override
  State<ChatRoomPage> createState() => _ChatRoomPageState();
}

class _ChatRoomPageState extends State<ChatRoomPage> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  bool _sending = false;

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _sending) return;

    setState(() => _sending = true);
    _controller.clear();
    try {
      await Provider.of<MessageViewModel>(
        context,
        listen: false,
      ).sendMessage(text);
    } finally {
      setState(() => _sending = false);
      _focus.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = AppThemes.colors(context);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Selector<MessageViewModel, Conversation>(
          selector: (context, vm) => vm.conversation,
          builder: (context, conversation, child) {
            return Row(
              spacing: 8,
              children: [
                CustomAvatar(
                  context: context,
                  name:
                      '${conversation.partner.firstName} ${conversation.partner.lastName}',
                  imageUrl: conversation.partner.avatarUrl,
                  diameter: 40,
                  statusThick: 0,
                ),
                Text(
                  '${conversation.partner.firstName} ${conversation.partner.lastName}',
                  style: AppFonts.style.headlineSmall.normal(context),
                ),
              ],
            );
          },
        ),
      ),
      body: Selector<MessageViewModel, (Conversation, List<Message>)>(
        selector: (context, vm) => (vm.conversation, vm.messages),
        builder: (context, data, child) {
          final conversation = data.$1;
          final messages = data.$2;
          return MessageList(
            name:
                '${conversation.partner.firstName} ${conversation.partner.lastName}',
            avatarUrl: conversation.partner.avatarUrl,
            activated: true,
            messages: messages,
          );
        },
      ),
      bottomNavigationBar: AnimatedPadding(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Row(
              children: [
                Expanded(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 160),
                    child: Scrollbar(
                      thickness: 0,
                      child: Stack(
                        children: [
                          TextField(
                            controller: _controller,
                            focusNode: _focus,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: colors.onInverseSurface,
                              hintText: AppStrings.chatInputPlaceHolder,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            keyboardType: TextInputType.multiline,
                            textInputAction: TextInputAction.newline,
                            minLines: 1,
                            maxLines: null,
                            onSubmitted: (_) {},
                          ),
                          Positioned(
                            bottom: 12.5,
                            right: 15,
                            child: ValueListenableBuilder<TextEditingValue>(
                              valueListenable: _controller,
                              builder: (_, value, __) {
                                final canSend =
                                    value.text.trim().isNotEmpty && !_sending;
                                return Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: canSend
                                        ? colors.onSurface
                                        : colors.onSurfaceVariant,
                                  ),
                                  child: IconButton(
                                    constraints: const BoxConstraints.tightFor(
                                      width: 36,
                                      height: 36,
                                    ),
                                    padding: EdgeInsets.zero,
                                    icon: Icon(
                                      Icons.arrow_upward,
                                      color: colors.onInverseSurface,
                                      size: AppFonts.size.sm,
                                    ),
                                    onPressed: canSend ? _send : null,
                                    tooltip: 'Gửi',
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/constants/strings.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';

class ConversationInput extends StatefulWidget {
  const ConversationInput({super.key, this.onSend});
  final Future<void> Function(String)? onSend;

  @override
  State<ConversationInput> createState() => _ConversationInputState();
}

class _ConversationInputState extends State<ConversationInput> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focus = FocusNode();
  bool _sending = false;

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _sending) return;

    setState(() => _sending = true);
    _controller.clear();

    try {
      if (widget.onSend != null) {
        await widget.onSend!(text);
      }
    } finally {
      if (mounted) {
        setState(() => _sending = false);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        children: [
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 160),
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
        ],
      ),
    );
  }
}

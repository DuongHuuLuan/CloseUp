import 'package:flutter/material.dart'; // Sử dụng material.dart để có đầy đủ các widget UI
import 'package:locket_clone/app/presentation/shared/custom_search.dart';

class ReplyInput extends StatefulWidget {
  final FocusNode focusNode;
  final Function(String content, {Function? onSuccess})? onSend;

  const ReplyInput({super.key, required this.focusNode, this.onSend});

  @override
  State<ReplyInput> createState() => _ReplyInputState();
}

class _ReplyInputState extends State<ReplyInput> {
  late final TextEditingController _textEditingController;

  @override
  void initState() {
    super.initState();
    _textEditingController = TextEditingController();
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final content = _textEditingController.text.trim();
    if (content.isNotEmpty) {
      print('ReplyInput: Calling onSend with content: $content');
      widget.onSend?.call(
        content,
        onSuccess: () {
          _textEditingController.clear();
          widget.focusNode.unfocus(); // Tùy chọn: unfocus sau khi gửi
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: [
          Expanded(
            child: CustomSearch(
              hintText: "Send message...",
              focusNode: widget.focusNode,
              controller: _textEditingController,
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.send, color: Colors.blueAccent),
            onPressed: _sendMessage,
          ),
        ],
      ),
    );
  }
}

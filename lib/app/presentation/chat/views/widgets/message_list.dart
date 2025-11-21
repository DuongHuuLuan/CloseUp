import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/message_empty.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/message_tile.dart';

class MessageList extends StatelessWidget {
  const MessageList({
    super.key,
    required this.partner,
    required this.messages,
    this.onReact,
    this.onRecall,
  });

  final Profile partner;
  final List<MessageItem> messages;
  final Future<void> Function(MessageItem item, String? emoji)? onReact;
  final Future<void> Function(MessageItem item)? onRecall;

  @override
  Widget build(BuildContext context) {
    return messages.isEmpty
        ? MessageEmpty(partner: partner)
        : ListView.builder(
            itemCount: messages.length,
            reverse: true,
            itemBuilder: (context, index) {
              return MessageTile(
                messages: messages,
                index: index,
                partner: partner,
                onReact: onReact,
                onRecall: onRecall,
              );
            },
          );
  }
}

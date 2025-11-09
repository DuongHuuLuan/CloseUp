import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/message_empty.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/message_tile.dart';

class MessageList extends StatelessWidget {
  const MessageList({super.key, required this.partner, required this.messages});

  final RelationItem partner;
  final List<MessageItem> messages;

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
              );
            },
          );
  }
}

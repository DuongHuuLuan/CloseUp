import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/chat_tile.dart';
import 'package:locket_clone/app/domain/models/message.dart';

class ChatList extends StatelessWidget {
  const ChatList({super.key, required this.chats});

  final List<({Profile profile, Message? message})> chats;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        return ChatTile(chat: chat);
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/features/chat/entities/conversation.dart';
import 'package:locket_clone/core/helpers/time_ago_helper.dart';
import 'package:locket_clone/core/styles/fonts.dart';
import 'package:locket_clone/core/styles/themes.dart';
import 'package:locket_clone/core/widgets/custom_avatar.dart';
import 'package:locket_clone/features/chat/entities/message.dart';

class ChatList extends StatelessWidget {
  const ChatList({super.key, required this.chats});

  final List<Conversation> chats;

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = AppThemes.colors(context);
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        final String lastMessage = chat.latestMessage != null
            ? chat.latestMessage!.content
            : "Chưa có câu trả lời nào!";
        final String lastUpdate = chat.latestMessage != null
            ? TimeAgoHelper.formatShort(chat.latestMessage!.timestamp)
            : "";
        final bool status = (chat.latestMessage != null)
            ? (chat.latestMessage!.role == MessageRole.partner &&
                  chat.latestMessage!.status == MessageStatus.unread)
            : false;
        return ListTile(
          leading: CustomAvatar(
            context: context,
            name: "${chat.partner.firstName} ${chat.partner.lastName}",
            activated: status,
          ),
          title: Text(
            "${chat.partner.firstName} ${chat.partner.lastName}",
            style: AppFonts.style.titleLarge.normal(context),
          ),
          subtitle: Text(
            lastMessage,
            style: status
                ? AppFonts.style.titleSmall.normal(context)
                : AppFonts.style.titleSmall.variant(context),
          ),
          trailing: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                lastUpdate,
                style: status
                    ? AppFonts.style.titleSmall.normal(context)
                    : AppFonts.style.titleSmall.variant(context),
              ),
              Icon(
                Icons.circle,
                size: AppFonts.size.md,
                color: status ? colors.primary : Colors.transparent,
              ),
            ],
          ),
          onTap: () => context.pushNamed(
            'chatRoom',
            pathParameters: {'partnerId': chat.partner.userId},
          ),
        );
      },
    );
  }
}

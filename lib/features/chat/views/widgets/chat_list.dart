import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/features/chat/entities/conversation.dart';
import 'package:locket_clone/core/helpers/time_ago_helper.dart';
import 'package:locket_clone/core/styles/fonts.dart';
import 'package:locket_clone/core/styles/themes.dart';
import 'package:locket_clone/core/widgets/custom_avatar.dart';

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
        final String lastMessage = chat.info != null
            ? chat.info!.lastMessage
            : "Chưa có câu trả lời nào!";
        final String lastUpdate = chat.info != null
            ? TimeAgoHelper.formatShort(chat.info!.lastUpdate)
            : "";
        final bool unread = chat.info != null ? chat.info!.unread : false;
        return ListTile(
          leading: CustomAvatar(
            context: context,
            name: "${chat.partner.firstName} ${chat.partner.lastName}",
            activated: unread,
          ),
          title: Text(
            "${chat.partner.firstName} ${chat.partner.lastName}",
            style: AppFonts.style.titleLarge.normal(context),
          ),
          subtitle: Text(
            lastMessage,
            style: unread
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
                style: unread
                    ? AppFonts.style.titleSmall.normal(context)
                    : AppFonts.style.titleSmall.variant(context),
              ),
              Icon(
                Icons.circle,
                size: AppFonts.size.md,
                color: unread ? colors.primary : Colors.transparent,
              ),
            ],
          ),
          onTap: () => context.pushNamed(
            'chatRoom',
            pathParameters: {'userId': chat.conversationId.toString()},
          ),
        );
      },
    );
  }
}
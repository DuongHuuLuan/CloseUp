import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/features/chat/presentation/models/chat_item.dart';
import 'package:locket_clone/shared/helpers/time_ago_helper.dart';
import 'package:locket_clone/shared/styles/fonts.dart';
import 'package:locket_clone/shared/styles/themes.dart';
import 'package:locket_clone/shared/widgets/custom_avatar.dart';

class ChatList extends StatelessWidget {
  final List<ChatItem> chats = [
    ChatItem(userId: '1', name: "Đào Lửa"),
    ChatItem(
      userId: '2',
      name: "Đạo Đức",
      status: ChatStatus(
        lastMessage: 'What???',
        lastTime: DateTime(2025, 9, 16),
        unread: true,
      ),
    ),
  ];

  ChatList({super.key});

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = AppThemes.colors(context);
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        final String lastMessage = chat.status != null
            ? chat.status!.lastMessage
            : "Chưa có câu trả lời nào!";
        final String lastTime = chat.status != null
            ? TimeAgoHelper.formatShort(chat.status!.lastTime)
            : "";
        final bool unread = chat.status != null ? chat.status!.unread : false;
        return ListTile(
          leading: CustomAvatar(
            context: context,
            name: chat.name,
            activated: unread,
          ),
          title: Text(
            chat.name,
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
                lastTime,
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
            pathParameters: {'userId': chat.userId.toString()},
          ),
        );
      },
    );
  }
}

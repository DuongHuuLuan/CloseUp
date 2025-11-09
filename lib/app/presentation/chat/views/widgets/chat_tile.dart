import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/helpers/string_helper.dart';
import 'package:locket_clone/app/core/helpers/time_ago_helper.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';

class ChatTile extends StatelessWidget {
  final ConversationItem chat;

  const ChatTile({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = AppThemes.colors(context);
    final String lastMessage = chat.message != null
        ? chat.message!.content
        : "Chưa có câu trả lời nào!";
    final String lastUpdate = chat.message != null
        ? TimeAgoHelper.formatShort(chat.message!.createdAt)
        : "";
    final bool status = (chat.message != null)
        ? (chat.message!.senderId == chat.profile.id &&
              chat.message!.seen == false)
        : false;
    return ListTile(
      leading: CustomAvatar(
        context: context,
        name: getFullName(chat.profile.firstName, chat.profile.lastName),
        imageUrl: chat.profile.avatarUrl,
        activated: status,
      ),
      title: Text(
        "${chat.profile.firstName} ${chat.profile.lastName}",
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
        'conversation',
        pathParameters: {'partnerId': chat.profile.id},
      ),
    );
  }
}

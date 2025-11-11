import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/helpers/string_helper.dart';
import 'package:locket_clone/app/core/helpers/time_ago_helper.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/message_emoji.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';

class MessageTile extends StatelessWidget {
  final List<MessageItem> messages;
  final int index;
  final Profile partner;

  const MessageTile({
    super.key,
    required this.messages,
    required this.index,
    required this.partner,
  });

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = AppThemes.colors(context);
    final msgItem = messages[index];
    final msg = msgItem.message;
    final post = msgItem.post;
    final lastMsg = (index == messages.length - 1) ? null : messages[index + 1];
    final isPartner = msg.senderId == partner.id;
    final time = msg.createdAt;
    final lastTime = lastMsg?.message.createdAt;
    final difference = lastTime?.difference(time).inMinutes;
    final isRecent = difference != null && difference > -5;

    final lastReply = lastMsg?.post;
    final isSome = post?.id == lastReply?.id;
    return Padding(
      padding: EdgeInsets.only(left: 10, right: 10, top: 2, bottom: 2),
      child: Column(
        children: [
          if (!isRecent)
            Container(
              padding: EdgeInsets.all(10),
              child: Text(
                TimeAgoHelper.formatFull(msg.createdAt),
                style: AppFonts.style.titleSmall.variant(context),
              ),
            ),
          if (post != null && !(isSome && isRecent))
            AspectRatio(
              aspectRatio: 1,
              child: Container(
                margin: EdgeInsets.only(top: 4, bottom: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(50),
                  border: BoxBorder.all(
                    color: colors.onSurface.withAlpha(50),
                    width: 1,
                  ),
                  image: DecorationImage(
                    image: NetworkImage(post.imageUrl!),
                    fit: BoxFit.cover,
                  ),
                ),
                child: null,
              ),
            ),
          SizedBox(height: msg.emoji != null ? 15 : 0),
          Align(
            alignment: post != null
                ? Alignment.center
                : isPartner
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 7.5,
              children: [
                isPartner
                    ? CustomAvatar(
                        context: context,
                        name: getFullName(partner.firstName, partner.lastName),
                        imageUrl: partner.avatarUrl,
                        diameter: 40,
                        statusThick: 0,
                      )
                    : const SizedBox.shrink(),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      padding: EdgeInsets.only(
                        left: 16,
                        right: 16,
                        top: 10,
                        bottom: 10,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(50)),
                        shape: BoxShape.rectangle,
                        color: isPartner
                            ? colors.onInverseSurface
                            : colors.onSurface,
                      ),
                      child: Text(
                        msg.content,
                        style: isPartner
                            ? AppFonts.style.titleLarge.normal(context)
                            : AppFonts.style.titleLarge.inverse(context),
                      ),
                    ),
                    msg.emoji != null
                        ? MessageEmoji(emoji: msg.emoji!, isPartner: isPartner)
                        : const SizedBox.shrink(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

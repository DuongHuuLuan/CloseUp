import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:locket_clone/app/core/helpers/string_helper.dart';
import 'package:locket_clone/app/core/helpers/time_ago_helper.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/conversation_action.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/message_emoji.dart';
import 'package:locket_clone/app/presentation/chat/views/widgets/message_reply.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';

class MessageTile extends StatelessWidget {
  final List<MessageItem> messages;
  final int index;
  final Profile partner;

  final Future<void> Function(MessageItem item, String? emoji)? onReact;
  final Future<void> Function(MessageItem item)? onRecall;

  const MessageTile({
    super.key,
    required this.messages,
    required this.index,
    required this.partner,
    this.onReact,
    this.onRecall,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppThemes.colors(context);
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
    final isSamePost = post?.id == lastReply?.id;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 2, 12, 2),
      child: Column(
        children: [
          if (!isRecent)
            Container(
              padding: const EdgeInsets.all(10),
              child: Text(
                TimeAgoHelper.formatFull(msg.createdAt),
                style: AppFonts.style.titleSmall.variant(context),
              ),
            ),
          if (post != null && !(isSamePost && isRecent))
            MessageReply(partner: partner, post: post),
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
                if (isPartner)
                  CustomAvatar(
                    name: getFullName(partner.firstName, partner.lastName),
                    imageUrl: partner.avatarUrl,
                    diameter: 40,
                    statusThick: 0,
                  )
                else
                  const SizedBox.shrink(),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onLongPress: () {
                    HapticFeedback.mediumImpact();
                    _showSheet(context: context, item: msgItem);
                  },
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          top: 10,
                          bottom: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(50),
                          ),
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
                      if (msg.emoji != null)
                        MessageEmoji(emoji: msg.emoji!, isPartner: isPartner),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showSheet({
    required BuildContext context,
    required MessageItem item,
  }) async {
    FocusManager.instance.primaryFocus?.unfocus();

    final now = DateTime.now().millisecondsSinceEpoch;
    final created = item.message.createdAt.millisecondsSinceEpoch;
    final recallable = now - created <= 86400000;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) {
        final isPartner = item.message.senderId == partner.id;
        return ConversationAction(
          isPartner: isPartner,
          currentEmoji: item.message.emoji,
          recallable: recallable,
          onToggleEmoji: (isPartner && onReact != null)
              ? (emoji) async => onReact!(item, emoji)
              : null,
          onCopy: () async {
            final content = item.message.content;
            if (content.trim().isEmpty) return;
            await Clipboard.setData(ClipboardData(text: content));
          },
          recall: (!isPartner && onRecall != null)
              ? () async => onRecall!(item)
              : null,
        );
      },
    );
  }
}

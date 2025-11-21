import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
            AspectRatio(
              aspectRatio: 1,
              child: Container(
                margin: const EdgeInsets.only(top: 4, bottom: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(
                    color: colors.onSurface.withAlpha(50),
                    width: 1,
                  ),
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(post.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: colors.onInverseSurface,
                        ),
                        padding: const EdgeInsets.all(8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CustomAvatar(
                              context: context,
                              name: getFullName(
                                partner.firstName,
                                partner.lastName,
                              ),
                              imageUrl: partner.avatarUrl,
                              diameter: 28,
                              statusThick: 0,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              isPartner
                                  ? getFullName(
                                      partner.firstName,
                                      partner.lastName,
                                    )
                                  : 'Bạn',
                              style: AppFonts.style.title.normal(context),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              TimeAgoHelper.formatFull(post.createdAt),
                              style: AppFonts.style.title.variant(context),
                            ),
                            const SizedBox(width: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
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
                if (isPartner)
                  CustomAvatar(
                    context: context,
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
        return _ReactionActionSheet(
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

class _ReactionActionSheet extends StatelessWidget {
  const _ReactionActionSheet({
    required this.isPartner,
    required this.recallable,
    this.currentEmoji,
    this.onToggleEmoji,
    this.onCopy,
    this.recall,
  });

  final bool isPartner;
  final bool recallable;
  final String? currentEmoji;
  final Future<void> Function(String? emoji)? onToggleEmoji;
  final Future<void> Function()? onCopy;
  final Future<void> Function()? recall;

  static const List<String> _emojis = [
    '❤️',
    '😂',
    '👍',
    '😮',
    '😢',
    '😭',
    '😡',
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isPartner && onToggleEmoji != null)
            Container(
              clipBehavior: Clip.hardEdge,
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 0),
              decoration: BoxDecoration(
                color: colors.onInverseSurface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: colors.shadow.withOpacity(0.25),
                    blurRadius: 18,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: _emojis.map((emoji) {
                    final bool isSelected = emoji == currentEmoji;
                    return IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () async {
                        final String? newEmoji = isSelected ? null : emoji;
                        await onToggleEmoji!(newEmoji);
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                      icon: Container(
                        alignment: Alignment.center,
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(18)),
                          color: isSelected
                              ? colors.onSurfaceVariant
                              : colors.onInverseSurface,
                        ),
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          Container(
            clipBehavior: Clip.hardEdge,
            margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            decoration: BoxDecoration(
              color: colors.onInverseSurface,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: colors.shadow.withOpacity(0.25),
                  blurRadius: 18,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        style: ButtonStyle(
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(0),
                                ),
                              ),
                        ),
                        onPressed: () async {
                          if (onCopy != null) {
                            await onCopy!();
                          }
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Đã sao chép'),
                                action: SnackBarAction(
                                  label: 'Đóng',
                                  textColor: colors.surface,
                                  onPressed: () {
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).hideCurrentSnackBar();
                                    }
                                  },
                                ),
                              ),
                            );
                            Navigator.of(context).pop();
                          }
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.copy, color: Colors.blue, size: 24),
                            SizedBox(width: 6, height: 36),
                            Text(
                              'Sao chép',
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Divider(
                    height: 0.5,
                    thickness: 0.5,
                    color: colors.onSurfaceVariant,
                  ),
                ),

                Row(
                  children: [
                    if (!isPartner && recall != null)
                      Expanded(
                        child: TextButton(
                          style: ButtonStyle(
                            shape:
                                MaterialStateProperty.all<
                                  RoundedRectangleBorder
                                >(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(0),
                                  ),
                                ),
                          ),
                          onPressed: recallable
                              ? () async {
                                  await recall!();
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Đã thu hồi'),
                                        action: SnackBarAction(
                                          label: 'Đóng',
                                          textColor: colors.surface,
                                          onPressed: () {
                                            if (context.mounted) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).hideCurrentSnackBar();
                                            }
                                          },
                                        ),
                                      ),
                                    );
                                    Navigator.of(context).pop();
                                  }
                                }
                              : null,
                          child: recallable
                              ? const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.undo,
                                      color: Colors.red,
                                      size: 24,
                                    ),
                                    SizedBox(width: 6, height: 36),
                                    Text(
                                      'Thu hồi',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ],
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.undo,
                                      color: colors.onSurfaceVariant,
                                      size: 24,
                                    ),
                                    SizedBox(width: 6, height: 36),
                                    Text(
                                      'Thu hồi',
                                      style: TextStyle(
                                        color: colors.onSurfaceVariant,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      )
                    else
                      Expanded(
                        child: TextButton(
                          style: ButtonStyle(
                            shape:
                                MaterialStateProperty.all<
                                  RoundedRectangleBorder
                                >(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(0),
                                  ),
                                ),
                          ),
                          onPressed: () async {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Đã báo cáo'),
                                  action: SnackBarAction(
                                    label: 'Đóng',
                                    textColor: colors.surface,
                                    onPressed: () {
                                      if (context.mounted) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).hideCurrentSnackBar();
                                      }
                                    },
                                  ),
                                ),
                              );
                              Navigator.of(context).pop();
                            }
                          },
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.report_problem,
                                color: Colors.red,
                                size: 24,
                              ),
                              SizedBox(width: 6, height: 36),
                              Text(
                                'Báo cáo',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Divider(
                    height: 0.5,
                    thickness: 0.5,
                    color: colors.onSurfaceVariant,
                  ),
                ),

                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        style: ButtonStyle(
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(0),
                                ),
                              ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.close,
                              color: colors.onSurface,
                              size: 24,
                            ),
                            const SizedBox(width: 6, height: 36),
                            Text(
                              'Đóng',
                              style: TextStyle(
                                color: colors.onSurface,
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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

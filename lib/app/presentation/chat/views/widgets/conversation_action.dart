import 'package:flutter/material.dart';

class ConversationAction extends StatelessWidget {
  const ConversationAction({
    super.key,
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

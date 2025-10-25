import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/themes.dart';

class MessageEmoji extends StatelessWidget {
  final String emoji;
  final bool isPartner;

  const MessageEmoji({super.key, required this.emoji, required this.isPartner});

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = AppThemes.colors(context);
    return Positioned(
      top: -15,
      right: isPartner ? -18 : null,
      left: isPartner ? null : -18,
      child: Container(
        alignment: Alignment.center,
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isPartner ? colors.onSurface : colors.onInverseSurface,
          border: BoxBorder.all(color: colors.surface, width: 3),
        ),
        child: Text(emoji),
      ),
    );
  }
}

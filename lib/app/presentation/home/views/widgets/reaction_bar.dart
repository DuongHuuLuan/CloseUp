import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:provider/provider.dart';

class ReactionBar extends StatelessWidget {
  final String shareId;
  final Function(String reactionType) onReactionSelected;

  const ReactionBar({
    super.key,
    required this.shareId,
    required this.onReactionSelected,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> reactions = [
      '❤️',
      '😂',
      '😮',
      '😢',
      '👍',
      '🙏',
    ]; // Các biểu tượng cảm xúc

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: reactions.map((reaction) {
          return GestureDetector(
            onTap: () => onReactionSelected(reaction),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(reaction, style: const TextStyle(fontSize: 24)),
            ),
          );
        }).toList(),
      ),
    );
  }
}

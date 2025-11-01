import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';

class HowToStepTile extends StatelessWidget {
  const HowToStepTile({
    super.key,
    required this.number,
    required this.content,
    required this.title,
  });

  final int number;
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 12,
            child: Text('$number', style: const TextStyle(fontSize: 14)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppFonts.style.bodyLarge.normal(context).bold(),
                ),
                const SizedBox(height: 4),
                Text(content, style: AppFonts.style.bodySmall.normal(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

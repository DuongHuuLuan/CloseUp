import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';

class FaqTitle extends StatefulWidget {
  const FaqTitle({super.key, required this.answer, required this.question});

  final String question;
  final String answer;

  @override
  State<FaqTitle> createState() => _FaqTitleState();
}

class _FaqTitleState extends State<FaqTitle> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    // final titleBg = color.surface;
    final qStyle = AppFonts.style.bodyLarge
        .normal(context)
        .bold()
        .copyWith(color: color.onSurface);
    final aStyle = AppFonts.style.body
        .normal(context)
        .copyWith(color: color.onSurfaceVariant, height: 1.4);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF1C1C1E)
            : const Color(0xFFF2F2F7),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          if (Theme.of(context).brightness == Brightness.dark)
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 6,
              offset: Offset(0, 3),
            )
          else
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
        ],
      ),
      child: ExpansionTile(
        title: Text(widget.question, style: qStyle),
        tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        collapsedTextColor: color.onSurface,
        textColor: color.onSurfaceVariant,
        initiallyExpanded: _open,
        onExpansionChanged: (value) => setState(() => _open = value),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Text(widget.answer, style: aStyle),
          ),
        ],
      ),
    );
  }
}

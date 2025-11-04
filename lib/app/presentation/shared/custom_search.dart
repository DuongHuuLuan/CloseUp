// lib/app/presentation/shared/custom_search.dart

import 'package:flutter/material.dart';

class CustomSearch extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final TextEditingController? controller; // THÊM DÒNG NÀY

  const CustomSearch({
    super.key,
    this.hintText = "Search...",
    this.onChanged,
    this.onTap,
    this.focusNode,
    this.controller, // THÊM VÀO CONSTRUCTOR
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final backgroundColor = theme.brightness == Brightness.dark
        ? Color(0xFF1E1E1E)
        : Color(0xFFFFFFFF);

    return Container(
      height: 45,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: backgroundColor,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller, // DÙNG CONTROLLER
              focusNode: focusNode,
              onChanged: onChanged,
              onTap: onTap,
              style: TextStyle(
                color: theme.brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black,
              ),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(
                  color: theme.brightness == Brightness.dark
                      ? Colors.white.withAlpha(150)
                      : Colors.black.withAlpha(150),
                ),
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

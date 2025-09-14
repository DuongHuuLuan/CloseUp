import 'package:flutter/material.dart';

class CustomSearch extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;

  const CustomSearch({
    super.key,
    this.hintText = "Search...",
    this.onChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: const Color.fromARGB(255, 110, 110, 110),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: onChanged,
              onTap: onTap,
              decoration: InputDecoration(
                hintText: hintText,
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),

          // ===== Overlay icon bên phải =====
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.favorite, size: 20),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.thumb_up, size: 20),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.fire_extinguisher, size: 20),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.more, size: 20),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

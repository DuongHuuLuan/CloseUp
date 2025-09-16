import 'package:flutter/material.dart';
import 'package:locket_clone/shared/styles/colors.dart';
import 'package:locket_clone/shared/styles/themes.dart';

class CustomAvatar extends StatelessWidget {
  const CustomAvatar({
    super.key,
    required this.context,
    required this.name,
    required this.activated,
    this.imageUrl,
    this.onTap,
  });

  final BuildContext context;

  final String name;

  final String? imageUrl;

  final bool activated;

  final double diameter = 55;

  final double statusThick = 3;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = AppThemes.colors(context);
    return Container(
      width: diameter,
      height: diameter,
      padding: EdgeInsets.all(statusThick),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: activated ? colors.primary : colors.inverseSurface,
      ),
      child: Container(
        padding: EdgeInsets.all(statusThick),
        decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surface),
        child: CircleAvatar(
          backgroundColor: colors.inverseSurface,
          backgroundImage: imageUrl != null ? NetworkImage(imageUrl!) : null,
          child: imageUrl == null
              ? Text(
                  _defaultImage(name),
                  style: TextStyle(
                    fontSize: diameter * 0.4,
                    color: colors.onSurfaceVariant,
                    fontWeight: FontWeight.bold,
                  ),
                )
              : null,
        ),
      ),
    );
  }

  String _defaultImage(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return "";
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}

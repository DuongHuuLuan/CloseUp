import 'dart:io';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String? label;
  final VoidCallback? onPressed;
  final Color? btnColor;
  final Color? labelColor;
  final IconData? icon;
  final String? imagePath;
  final double? btnWidth;
  final double? btnHeight;
  final double? imageHeight;
  final double? imageWidth;
  final double? iconSize;
  final Color? iconColor;
  final double? radius;
  final String? userName;

  const CustomButton({
    super.key,
    this.label,
    this.onPressed,
    this.btnWidth,
    this.btnHeight,
    this.imageHeight,
    this.imageWidth,
    this.imagePath,
    this.icon,
    this.btnColor,
    this.radius = 12,
    this.iconSize,
    this.iconColor,
    this.labelColor,
    this.userName,
  });

  @override
  Widget build(BuildContext context) {
    Widget? leading;

    if (imagePath != null && imagePath!.isNotEmpty) {
      final bool isLocalFile =
          !imagePath!.startsWith('http') && imagePath!.startsWith('/');
      leading = ClipRRect(
        borderRadius: BorderRadius.circular(radius!),
        child: isLocalFile
            ? Image.file(
                File(imagePath!),
                width: imageWidth ?? btnWidth,
                height: imageHeight ?? btnHeight,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox.shrink();
                },
              )
            : Image.network(
                imagePath!,
                width: imageWidth ?? btnWidth,
                height: imageHeight ?? btnHeight,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox.shrink();
                },
              ),
      );
    } else if (userName != null && userName!.isNotEmpty) {
      leading = const SizedBox.shrink();
    } else if (icon != null) {
      leading = Icon(icon, size: iconSize, color: iconColor);
    }

    return SizedBox(
      width: btnWidth ?? double.infinity,
      height: btnHeight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: btnColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius!),
          ),
          minimumSize: Size.zero,
          padding: EdgeInsets.zero,
          alignment: Alignment.center,
        ),
        child: Center(
          child: (leading != null && label != null)
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    leading,
                    const SizedBox(width: 6),
                    Text(label!, style: TextStyle(color: labelColor)),
                  ],
                )
              : (label != null)
              ? Text(label!, style: TextStyle(color: labelColor))
              : (leading ?? const SizedBox()),
        ),
      ),
    );
  }

  Widget _buildTextAvatar(BuildContext context, String name) {
    return Container(
      width: imageWidth ?? btnWidth,
      height: imageHeight ?? btnHeight,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(radius!),
      ),
      child: Text(
        _defaultImage(name),
        style: TextStyle(
          color: labelColor ?? Colors.white,
          fontSize: (imageHeight ?? btnHeight ?? 24) / 2.5,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  String _defaultImage(String name) {
    final parts = name.trim().split(RegExp(r'\\s+'));
    if (parts.isEmpty) return "";
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';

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
  final Widget? child; // Add child property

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
    this.child, // Add child to constructor
  });

  @override
  Widget build(BuildContext context) {
    Widget? leading;

    if (imagePath != null || (userName != null && userName!.isNotEmpty)) {
      leading = CustomAvatar(
        context: context,
        diameter: btnWidth ?? 55, // Sử dụng btnWidth làm đường kính mặc định
        name: userName ?? '',
        imageUrl: imagePath,
        statusThick: 0, // Không cần viền trạng thái cho CustomButton
      );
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
          child:
              child ?? // Use child if provided
              ((leading != null && label != null)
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
                  : (leading ?? const SizedBox())),
        ),
      ),
    );
  }
}

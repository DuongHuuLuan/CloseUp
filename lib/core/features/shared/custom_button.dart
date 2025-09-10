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
  });

  @override
  Widget build(BuildContext context) {
    Widget? leading;

    if (imagePath != null) {
      leading = ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          imagePath!,
          width: imageWidth,
          height: imageHeight,
          fit: BoxFit.cover,
        ),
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
          child: (leading != null && label != null)
              ? Row(
                  mainAxisSize: MainAxisSize.min, 
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    leading,
                    const SizedBox(width: 6),
                    Text(
                      label!,
                      style: TextStyle(color: labelColor),
                    ),
                  ],
                )
              : (label != null)
                  ? Text(
                      label!,
                      style: TextStyle(color: labelColor),
                    )
                  : (leading ?? const SizedBox()),
        ),
      ),
    );
  }
}

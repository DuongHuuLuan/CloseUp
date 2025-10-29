import 'dart:io';
import 'package:flutter/material.dart';

class CustomPhotoCard extends StatelessWidget {
  final String imagePath;
  final double width;
  final double height;
  final double borderRadius;
  final BoxShadow? boxShadow;
  final Widget? overlay;

  const CustomPhotoCard({
    super.key,
    required this.imagePath,
    this.width = 150,
    this.height = 200,
    this.borderRadius = 12,
    this.boxShadow,
    this.overlay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: boxShadow != null ? [boxShadow!] : [],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (imagePath.isNotEmpty)
              Image.file(File(imagePath), fit: BoxFit.cover)
            else
              Container(color: Colors.grey),
            if (overlay != null)
              Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: Center(child: overlay),
              ),
          ],
        ),
      ),
    );
  }
}

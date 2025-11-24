// ignore_for_file: unnecessary_underscores

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:locket_clone/app/core/helpers/image_cache_helper.dart';

class CustomAvatar extends StatelessWidget {
  const CustomAvatar({
    super.key,
    required this.name,
    this.activated = false,
    this.imageUrl,
    this.diameter = 55,
    this.statusThick = 3,
    this.onTap,
  });

  final String name;
  final String? imageUrl;
  final bool activated;
  final double diameter;
  final double statusThick;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppThemes.colors(context);
    final totalPadding = statusThick * 2;
    final innerDiameter = diameter - totalPadding;
    final imageSize = innerDiameter - totalPadding;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: diameter,
        height: diameter,
        padding: EdgeInsets.all(statusThick),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: activated ? colors.primary : colors.onInverseSurface,
        ),
        child: Container(
          width: innerDiameter,
          height: innerDiameter,
          padding: EdgeInsets.all(statusThick),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.surface,
          ),
          child: CircleAvatar(
            backgroundColor: colors.onInverseSurface,
            child: ClipOval(
              child: imageUrl != null
                  ? _buildImageFuture(colors, imageSize)
                  : _buildInitials(colors),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInitials(ColorScheme colors) {
    return Center(
      child: Text(
        _defaultImage(name),
        style: TextStyle(
          fontSize: diameter * 0.4,
          color: colors.onSurfaceVariant,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildImageFuture(ColorScheme colors, double imageSize) {
    return FutureBuilder<String>(
      future: cacheImageAndGetPath(imageUrl!),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoading(colors);
        }

        if (!snapshot.hasData || snapshot.hasError) {
          return _buildInitials(colors);
        }

        final cachedPath = snapshot.data!;
        final isLocalFile =
            !cachedPath.startsWith('http') && File(cachedPath).existsSync();

        return isLocalFile
            ? _buildLocalImage(cachedPath, imageSize, colors)
            : _buildNetworkImage(cachedPath, imageSize, colors);
      },
    );
  }

  Widget _buildLoading(ColorScheme colors) {
    return Center(child: CircularProgressIndicator(color: colors.primary));
  }

  Widget _buildLocalImage(String path, double size, ColorScheme colors) {
    return Image.file(
      File(path),
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _buildInitials(colors),
    );
  }

  Widget _buildNetworkImage(String url, double size, ColorScheme colors) {
    return CachedNetworkImage(
      imageUrl: url,
      width: size,
      height: size,
      fit: BoxFit.cover,
      placeholder: (_, __) => _buildLoading(colors),
      errorWidget: (_, __, ___) => _buildInitials(colors),
    );
  }

  String _defaultImage(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return "?";

    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}

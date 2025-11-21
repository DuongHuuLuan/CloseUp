// import 'package:flutter/material.dart';
// import 'package:locket_clone/app/core/styles/themes.dart';

// class CustomAvatar extends StatelessWidget {
//   const CustomAvatar({
//     super.key,
//     required this.context,
//     required this.name,
//     this.activated = false,
//     this.imageUrl,
//     this.diameter = 55,
//     this.statusThick = 3,
//     this.onTap,
//   });

//   final BuildContext context;

//   final String name;

//   final String? imageUrl;

//   final bool activated;

//   final double diameter;

//   final double statusThick;

//   final VoidCallback? onTap;

//   @override
//   Widget build(BuildContext context) {
//     ColorScheme colors = AppThemes.colors(context);
//     return Container(
//       width: diameter,
//       height: diameter,
//       padding: EdgeInsets.all(statusThick),
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: activated ? colors.primary : colors.onInverseSurface,
//       ),
//       child: Container(
//         padding: EdgeInsets.all(statusThick),
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: colors.surface,
//         ),
//         child: CircleAvatar(
//           backgroundColor: colors.onInverseSurface,
//           backgroundImage: imageUrl != null ? NetworkImage(imageUrl!) : null,
//           child: imageUrl == null
//               ? Text(
//                   _defaultImage(name),
//                   style: TextStyle(
//                     fontSize: diameter * 0.4,
//                     color: colors.onSurfaceVariant,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 )
//               : null,
//         ),
//       ),
//     );
//   }

//   String _defaultImage(String name) {
//     final parts = name.trim().split(RegExp(r'\s+'));
//     if (parts.isEmpty) return "";
//     if (parts.length == 1) return parts[0][0].toUpperCase();
//     return (parts.first[0] + parts.last[0]).toUpperCase();
//   }
// }

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:locket_clone/app/core/helpers/image_cache_helper.dart';

class CustomAvatar extends StatelessWidget {
  const CustomAvatar({
    super.key,
    required this.context,
    required this.name,
    this.activated = false,
    this.imageUrl,
    this.diameter = 55,
    this.statusThick = 3,
    this.onTap,
  });

  final BuildContext context;
  final String name;
  final String? imageUrl;
  final bool activated;
  final double diameter;
  final double statusThick;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = AppThemes.colors(context);
    final totalPadding = statusThick * 2;
    final innerDiameter = diameter - totalPadding;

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
            child: imageUrl != null && imageUrl!.isNotEmpty
                ? FutureBuilder<String>(
                    future: cacheImageAndGetPath(imageUrl!),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: colors.primary,
                          ),
                        );
                      }
                      if (snapshot.hasError || snapshot.data == null) {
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
                      final cachedPath = snapshot.data!;
                      final isLocalFile =
                          !cachedPath.startsWith('http') &&
                          File(cachedPath).existsSync();
                      return isLocalFile
                          ? Image.file(
                              File(cachedPath),
                              width: innerDiameter - (statusThick * 2),
                              height: innerDiameter - (statusThick * 2),
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Center(
                                    child: Text(
                                      _defaultImage(name),
                                      style: TextStyle(
                                        fontSize: diameter * 0.4,
                                        color: colors.onSurfaceVariant,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                            )
                          : CachedNetworkImage(
                              imageUrl: cachedPath,
                              width: innerDiameter - (statusThick * 2),
                              height: innerDiameter - (statusThick * 2),
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Center(
                                child: CircularProgressIndicator(
                                  color: colors.primary,
                                ),
                              ),
                              errorWidget: (context, url, error) => Center(
                                child: Text(
                                  _defaultImage(name),
                                  style: TextStyle(
                                    fontSize: diameter * 0.4,
                                    color: colors.onSurfaceVariant,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                    },
                  )
                : Center(
                    child: Text(
                      _defaultImage(name),
                      style: TextStyle(
                        fontSize: diameter * 0.4,
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  String _defaultImage(String name) {
    if (name.trim().isEmpty) return "?";
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}

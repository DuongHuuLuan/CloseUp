import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

enum TransitionType { slide, fade, scale, rotate, size, defaultPlatform }

Page<dynamic> buildPageWithTransition({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
  TransitionType type = TransitionType.slide,
  Duration transitionDuration = const Duration(milliseconds: 350),
  Curve curve = Curves.easeInOut,
}) {
  if (type == TransitionType.defaultPlatform) {
    return MaterialPage(key: state.pageKey, child: child);
  }
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curvedAnimation = CurvedAnimation(parent: animation, curve: curve);

      switch (type) {
        case TransitionType.slide:
          //slide tu phai sang trai
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(curvedAnimation),
            child: child,
          );
        case TransitionType.fade:
          // hieu ung mo dan
          return FadeTransition(opacity: curvedAnimation, child: child);
        case TransitionType.scale:
          // hieu ung phong to
          return ScaleTransition(
            scale: Tween<double>(begin: 0.8, end: 1.0).animate(curvedAnimation),
            child: child,
          );
        // hieu ung xoay
        case TransitionType.rotate:
          return RotationTransition(
            turns: Tween<double>(begin: 0.0, end: 1.0).animate(curvedAnimation),
            child: child,
          );

        // thay doi kich thuoc
        case TransitionType.size:
          return Align(
            alignment: Alignment.center,
            child: SizeTransition(sizeFactor: curvedAnimation, child: child),
          );
        case TransitionType.defaultPlatform:
          return child;
      }
    },
  );
}

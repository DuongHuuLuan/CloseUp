import 'package:flutter/material.dart';

class AppFonts {
  static final size = (
    tiny: 10.0, // small label
    xs: 12.0, // small body, label
    sm: 14.0, // small title, body, large label
    md: 16.0, // title, large body
    lg: 18.0, // large title
    xl: 20.0, // small heading
    xxl: 24.0, // heading 
    xxxl: 28.0, // large heading
    huge: 32.0 // display
  );

  static final weight = (
    light: FontWeight.w300, // display
    regular: FontWeight.w400, // body
    medium: FontWeight.w500, // label
    semi: FontWeight.w600, // title
    bold: FontWeight.w700, // heading
    black: FontWeight.w800 // display
  );

  static final color = (
    main: (BuildContext context) => Theme.of(context).colorScheme.primary,
    normal: (BuildContext context) => Theme.of(context).colorScheme.onSurface,
    variant: (BuildContext context) => Theme.of(context).colorScheme.onSurfaceVariant
  );
}

void example(BuildContext context) {
  Text(
    'Hello, Flutter!',
    style: TextStyle(
      fontSize: AppFonts.size.md,
      color: AppFonts.color.normal(context),
      fontWeight: AppFonts.weight.bold
    ),
  );
}
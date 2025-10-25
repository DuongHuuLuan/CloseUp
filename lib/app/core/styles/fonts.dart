import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/themes.dart';

class AppFonts {
  static final size = (
    tiny: 10.0,
    xs: 12.0,
    sm: 14.0,
    md: 16.0,
    lg: 18.0,
    xl: 20.0,
    xxl: 24.0,
    xxxl: 28.0,
    huge: 32.0,
  );

  static final weight = (
    light: FontWeight.w300,
    regular: FontWeight.w400,
    medium: FontWeight.w500,
    semi: FontWeight.w600,
    bold: FontWeight.w700,
    extra: FontWeight.w800,
    black: FontWeight.w900,
  );

  static final color = (
    primary: (BuildContext context) => colors(context).primary,
    secondary: (BuildContext context) => colors(context).secondary,
    normal: (BuildContext context) => colors(context).onSurface,
    inverse: (BuildContext context) => colors(context).surface,
    variant: (BuildContext context) => colors(context).onSurfaceVariant,
  );

  static final style = (
    // label
    labelSmall: TextStyle(fontSize: size.tiny, fontWeight: weight.regular),
    label: TextStyle(fontSize: size.xs, fontWeight: weight.medium),
    labelLarge: TextStyle(fontSize: size.sm, fontWeight: weight.semi),

    //body
    bodySmall: TextStyle(fontSize: size.xs, fontWeight: weight.light),
    body: TextStyle(fontSize: size.sm, fontWeight: weight.regular),
    bodyLarge: TextStyle(fontSize: size.md, fontWeight: weight.medium),

    //title
    titleSmall: TextStyle(fontSize: size.sm, fontWeight: weight.medium),
    title: TextStyle(fontSize: size.md, fontWeight: weight.semi),
    titleLarge: TextStyle(fontSize: size.lg, fontWeight: weight.bold),

    //headline
    headlineSmall: TextStyle(fontSize: size.xl, fontWeight: weight.semi),
    headline: TextStyle(fontSize: size.xxl, fontWeight: weight.bold),
    headlineLarge: TextStyle(fontSize: size.xxxl, fontWeight: weight.extra),

    //display
    display: TextStyle(fontSize: size.huge, fontWeight: weight.black),
  );

  static ColorScheme colors(BuildContext context) => AppThemes.colors(context);
}

extension TextStyleExt on TextStyle {
  TextStyle primary(BuildContext context) =>
      apply(color: AppFonts.color.primary(context));
  TextStyle secondary(BuildContext context) =>
      apply(color: AppFonts.color.secondary(context));
  TextStyle normal(BuildContext context) =>
      apply(color: AppFonts.color.normal(context));
  TextStyle inverse(BuildContext context) =>
      apply(color: AppFonts.color.inverse(context));
  TextStyle variant(BuildContext context) =>
      apply(color: AppFonts.color.variant(context));
  TextStyle bold() => copyWith(fontWeight: AppFonts.weight.bold);
}

//Cách áp dụng
void example(BuildContext context) {
  //Dùng nhanh: AppFonts.style.<type>.<color>(context)
  Text('Hello, Flutter!', style: AppFonts.style.titleSmall.normal(context));

  //Tùy chinh: AppFonts.style.<type>.copyWith(...)
  Text(
    'Hello, Flutter!',
    style: AppFonts.style.titleSmall.copyWith(
      color: AppFonts.color.normal(context),
      //Tùy chỉnh thêm nếu cần (fontSize, fontWeight,...)
    ),
  );

  //Thủ công: TextStyle(...)
  Text(
    'Hello, Flutter!',
    style: TextStyle(
      fontSize: AppFonts.size.sm,
      color: AppFonts.color.normal(context),
      fontWeight: AppFonts.weight.regular,
    ),
  );
}

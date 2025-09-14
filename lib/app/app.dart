import 'package:flutter/material.dart';
import 'package:locket_clone/app/routes.dart';
import 'package:locket_clone/shared/styles/themes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Locket Clone',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.system,
    );
  }
}

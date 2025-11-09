import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<String>(create: (_) => 'u0'),
      ],
      child: MaterialApp.router(
        title: 'Locket Clone',
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
        theme: AppThemes.lightTheme,
        darkTheme: AppThemes.darkTheme,
        themeMode: ThemeMode.system,
      ),
    );
  }
}

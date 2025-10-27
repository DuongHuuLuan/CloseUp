import 'package:flutter/material.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/router.dart';
import 'package:locket_clone/app/presentation/home/views/helper/camera_provider.dart';
import 'package:locket_clone/app/presentation/home/views/helper/page_controller_provider.dart';

import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<CameraProvider>(
          create: (_) => CameraProvider()..initCamera(),
        ),
        ChangeNotifierProvider<PageControllerProvider>(
          create: (context) => PageControllerProvider(),
        ),
        Provider<LocalDataSource>(create: (context) => LocalDataSource.I),
        Provider<String>(create: (context) => 'u0'),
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

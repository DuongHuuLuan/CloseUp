import 'package:flutter/material.dart';
import 'package:locket_clone/app/data/repositories/post_repo_impl.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:provider/provider.dart';

import 'package:locket_clone/app/presentation/home/views/helper/page_controller_provider.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<LocalDataSource>(create: (_) => LocalDataSource.I),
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

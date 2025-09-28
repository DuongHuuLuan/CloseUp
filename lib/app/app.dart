import 'package:flutter/material.dart';
import 'package:locket_clone/app/router.dart';
import 'package:locket_clone/core/data/repositories/conversation_repo_impl.dart';
import 'package:locket_clone/core/data/services/database_service.dart';
import 'package:locket_clone/core/styles/themes.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<SQLiteService>(create: (_) => SQLiteService()),
        Provider<DbEvents>(create: (_) => DbEvents()),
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

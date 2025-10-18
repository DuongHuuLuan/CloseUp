import 'package:flutter/material.dart';
import 'package:locket_clone/app/router.dart';
import 'package:locket_clone/core/data/repositories/profile_repo_impl.dart';
import 'package:locket_clone/core/data/services/database_service.dart';
import 'package:locket_clone/core/data/services/pocketbase_service.dart';
import 'package:locket_clone/core/database/daos.dart';
import 'package:locket_clone/core/styles/themes.dart';
import 'package:locket_clone/features/settings/repositories/profile_repo.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dbs = DatabaseService.I;

    return MultiProvider(
      providers: [
        Provider<CloseupsDao>(create: (_) => CloseupsDao(dbs.db)),
        Provider<FriendsDao>(create: (context) => FriendsDao(dbs.db)),
        Provider<ConversationsDao>(
          create: (context) => ConversationsDao(dbs.db),
        ),
        Provider<MessagesDao>(create: (context) => MessagesDao(dbs.db)),
        Provider<String>(create: (context) => 'u0'),
        //
        Provider<UsersDao>(create: (context) => UsersDao(dbs.db)),
        Provider<PocketBaseService>(create: (context) => PocketBaseService.I),
        Provider<ProfileRepository>(
          create: (context) => ProfileRepoImpl(
            currentUserId: context.read<String>(),
            dao: context.read<UsersDao>(),
            pd: context.read<PocketBaseService>(),
          ),
        ),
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

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/data/repositories/auth_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/live_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/message_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/other_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/post_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/profile_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/relation_repo_impl.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/di.dart';
import 'package:locket_clone/app/domain/repositories/auth_repo.dart';
import 'package:locket_clone/app/domain/repositories/live_repo.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/domain/repositories/other_repo.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/manager.dart';
import 'package:locket_clone/app/router.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp(this.router, {super.key});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Locket Clone',
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.system,
    );
  }
}

void startApp() async {
  await setupDI();

  final dataSource = await DataSource.getInstance();

  final authRepo = AuthRepoImpl(dataSource);
  final liveRepo = LiveRepoImpl(dataSource);
  final profileRepo = ProfileRepoImpl(dataSource);
  final relationRepo = RelationRepoImpl(dataSource);
  final postRepo = PostRepoImpl(dataSource);
  final messageRepo = MessageRepoImpl(dataSource);
  final otherRepo = OtherRepoImpl(dataSource);

  final appManager = AppManager(authRepo, liveRepo);

  runApp(
    MultiProvider(
      providers: [
        Provider<AuthRepository>.value(value: authRepo),
        Provider<LiveRepository>.value(value: liveRepo),
        Provider<ProfileRepository>.value(value: profileRepo),
        Provider<PostRepository>.value(value: postRepo),
        Provider<RelationRepository>.value(value: relationRepo),
        Provider<MessageRepository>.value(value: messageRepo),
        Provider<OtherRepository>.value(value: otherRepo),
        ChangeNotifierProvider<AppManager>.value(value: appManager),
      ],
      child: MyApp(AppRouter.setup(appManager)),
    ),
  );
}
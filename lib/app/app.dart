import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/data/repositories/auth_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/live_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/message_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/other_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/post_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/profile_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/relation_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/share_repo_impl.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/di.dart';
import 'package:locket_clone/app/domain/repositories/auth_repo.dart';
import 'package:locket_clone/app/domain/repositories/live_repo.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/domain/repositories/other_repo.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/domain/repositories/share_repo.dart';
import 'package:locket_clone/app/manager.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/router.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';

class MyApp extends StatefulWidget {
  const MyApp(this.router, {super.key});
  final GoRouter router;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  AppLifecycleState _lastState = AppLifecycleState.resumed;
  Timer? _pingTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _startPing();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppManager>(
      builder: (context, manager, child) {
        return MaterialApp.router(
          title: 'CloseUP',
          routerConfig: widget.router,
          debugShowCheckedModeBanner: false,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: manager.themeMode,
        );
      },
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pingTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lastState = state;
  }

  void _startPing() {
    _pingTimer?.cancel();
    _pingTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      FlutterBackgroundService().invoke('ping', {
        'state': _lastState.toString().split('.').last,
      });
    });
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
  final shareRepo = ShareRepoImpl(dataSource);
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
        Provider<ShareRepository>.value(value: shareRepo),
        Provider<RelationRepository>.value(value: relationRepo),
        Provider<MessageRepository>.value(value: messageRepo),
        Provider<OtherRepository>.value(value: otherRepo),
        ChangeNotifierProvider<AppManager>.value(value: appManager),
      ],
      child: MyApp(AppRouter.setup(appManager)),
    ),
  );
}

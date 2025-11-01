import 'package:flutter/material.dart';
import 'package:locket_clone/app/data/repositories/post_repo_impl.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/presentation/home/views/helper/camera_provider.dart';
import 'package:locket_clone/app/presentation/home/views/helper/page_controller_provider.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/router.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final CameraProvider _cameraProvider;
  late Future<void> _initFuture;

  @override
  void initState() {
    super.initState();
    _cameraProvider = CameraProvider();
    _initFuture = _cameraProvider.initCamera();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _initFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        return MultiProvider(
          providers: [
            ChangeNotifierProvider<CameraProvider>.value(
              value: _cameraProvider,
            ),
            ChangeNotifierProvider<PageControllerProvider>(
              create: (_) => PageControllerProvider(),
            ),
            Provider<LocalDataSource>(create: (_) => LocalDataSource.I),
            Provider<String>(create: (_) => 'u0'),
            ProxyProvider2<LocalDataSource, String, PostRepository>(
              update: (_, local, userId, __) => PostRepoImpl(local.db, userId),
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
      },
    );
  }

  @override
  void dispose() {
    _cameraProvider.dispose();
    super.dispose();
  }
}

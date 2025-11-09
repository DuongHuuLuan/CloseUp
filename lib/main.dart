import 'package:flutter/material.dart';
import 'package:locket_clone/app/app.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';
import 'package:locket_clone/app/di.dart';
import 'package:provider/provider.dart';

void main() async {
  runDI();

  final local = await LocalDataSource.getInstance();
  final remote = await RemoteDataSource.getInstance();

  runApp(
    MultiProvider(
      providers: [
        Provider<LocalDataSource>(create: (_) => local),
        Provider<RemoteDataSource>(create: (_) => remote),
      ],
      child: const MyApp(),
    ),
  );
}

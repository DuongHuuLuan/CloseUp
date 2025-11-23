import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/connection.dart';
import 'package:locket_clone/app/data/sources/local/drift/services/custom_service.dart';
import 'package:locket_clone/app/data/sources/local/drift/services/user_service.dart';
import 'package:locket_clone/app/data/sources/local/drift/services/message_service.dart';
import 'package:locket_clone/app/data/sources/local/drift/services/post_service.dart';
import 'package:locket_clone/app/data/sources/local/drift/services/profile_service.dart';
import 'package:locket_clone/app/data/sources/local/drift/services/relation_service.dart';
import 'package:locket_clone/app/data/sources/local/drift/services/share_service.dart';

class LocalDataSource {
  final DriftBase _db;
  int get versionId => _db.schemaVersion;

  //TODO(Test): Chỉ public trong giai đoạn test
  DriftBase get db => _db;

  final DriftUserService authService;
  final DriftProfileService profileService;
  final DriftRelationService relationService;
  final DriftPostService postService;
  final DriftShareService shareService;
  final DriftMessageService messageService;
  final DriftCustomService customService;

  LocalDataSource._(this._db)
    : authService = DriftUserService(_db),
      profileService = DriftProfileService(_db),
      relationService = DriftRelationService(_db),
      postService = DriftPostService(_db),
      shareService = DriftShareService(_db),
      messageService = DriftMessageService(_db),
      customService = DriftCustomService(_db);

  static LocalDataSource? _instance;
  static LocalDataSource? _backgroundInstance;

  static Future<LocalDataSource> getInstance() async {
    if (_instance != null) return _instance!;

    final fileName = dotenv.env['DRIFTBASE_NAME'] ?? 'app.db';
    final local = await DriftConnection.open(fileName);

    _instance = LocalDataSource._(local);
    return _instance!;
  }

  static Future<LocalDataSource> getBackgroundInstance() async {
    if (_backgroundInstance != null) return _backgroundInstance!;

    final fileName = dotenv.env['DRIFTBASE_NAME'] ?? 'app.db';
    final local = await DriftConnection.open(fileName);

    _backgroundInstance = LocalDataSource._(local);
    return _backgroundInstance!;
  }

  void dispose() {
    DriftConnection.close(_db);
    _instance = null;
    _backgroundInstance = null;
  }
}

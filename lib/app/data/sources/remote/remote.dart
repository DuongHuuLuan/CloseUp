import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/connection.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/services/auth_service.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/services/message_service.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/services/post_service.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/services/profile_service.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/services/realtime_service.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/services/relation_service.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/services/share_service.dart';
import 'package:pocketbase/pocketbase.dart';

class RemoteDataSource {
  final PocketBase _pb;
  String? get userId => _pb.authStore.record?.id;

  PocketBase get pb => _pb;

  final PocketAuthService authService;
  final PocketProfileService profileService;
  final PocketRelationService relationService;
  final PocketPostService postService;
  final PocketShareService shareService;
  final PocketMessageService messageService;
  final PocketRealtimeService realtimeService;

  RemoteDataSource._(this._pb)
    : authService = PocketAuthService(_pb),
      profileService = PocketProfileService(_pb),
      relationService = PocketRelationService(_pb),
      postService = PocketPostService(_pb),
      shareService = PocketShareService(_pb),
      messageService = PocketMessageService(_pb),
      realtimeService = PocketRealtimeService(_pb);

  static RemoteDataSource? _instance;
  static RemoteDataSource? _backgroundInstance;

  static Future<RemoteDataSource> getInstance() async {
    if (_instance != null) return _instance!;

    final baseUrl = dotenv.env['POCKETBASE_URL'] ?? 'http://10.0.2.2:8090';
    final remote = await PocketConnection.open(baseUrl);

    _instance = RemoteDataSource._(remote);
    return _instance!;
  }

  static Future<RemoteDataSource> getBackgroundInstance() async {
    if (_backgroundInstance != null) return _backgroundInstance!;

    final baseUrl = dotenv.env['POCKETBASE_URL'] ?? 'http://10.0.2.2:8090';
    final remote = await PocketConnection.open(baseUrl);

    _backgroundInstance = RemoteDataSource._(remote);
    return _backgroundInstance!;
  }

  void dispose() {
    PocketConnection.close(_pb);
    _instance = null;
    _backgroundInstance = null;
  }
}

import 'dart:async';
import 'dart:ui';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/data/repositories/auth_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/live_repo_impl.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/manager.dart';
import 'package:locket_clone/app/platform/notification_platform.dart';

@pragma('vm:entry-point')
class BackgroundPlatform {
  static final channelId = 'background_channel';
  static final channelName = 'Background Service';
  static final channelDescription = 'Channel cho dịch vụ dưới nền';

  static final FlutterLocalNotificationsPlugin plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    final service = FlutterBackgroundService();

    final AndroidNotificationChannel channel = AndroidNotificationChannel(
      channelId,
      channelName,
      description: channelDescription,
      importance: Importance.low,
    );

    await plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    await service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        autoStart: true,
        autoStartOnBoot: true,
        isForegroundMode: true,
        notificationChannelId: channelId,
        initialNotificationTitle: 'Dịch vụ nền đang chạy',
        initialNotificationContent: 'Đang đồng bộ dữ liệu',
      ),
      iosConfiguration: IosConfiguration(
        autoStart: true,
        onForeground: onStart,
      ),
    );
  }

  @pragma('vm:entry-point')
  static void onStart(ServiceInstance service) async {
    DartPluginRegistrant.ensureInitialized();

    await NotificationPlatform.init();
    await dotenv.load();

    final source = await DataSource.getBackgroundInstance();
    final authRepo = AuthRepoImpl(source);
    final liveRepo = LiveRepoImpl(source);

    DateTime lastPing = DateTime.now();
    bool appAlive = false;

    AppManager? appManager;

    if (service is AndroidServiceInstance) {
      service.setAsForegroundService();
      service.setForegroundNotificationInfo(
        title: 'Dịch vụ nền đang chạy?',
        content: 'Đang đồng bộ dữ liệu?',
      );

      service.on('ping').listen((event) async {
        lastPing = DateTime.now();
        appAlive = true;

        final state = (event?['state'] as String?) ?? 'unknown';

        if (state == 'resumed') {
          appManager?.dispose();
          appManager = null;
        } else {
          appManager ??= AppManager(authRepo, liveRepo);
        }
      });

      service.on('stop').listen((event) async {
        appManager?.dispose();
        appManager = null;
        await service.stopSelf();
      });

      Timer.periodic(const Duration(seconds: 5), (timer) async {
        final difference = DateTime.now().difference(lastPing).inSeconds;
        service.setAsForegroundService();
        service.setForegroundNotificationInfo(
          title: 'Dịch vụ nền đang chạy',
          content: 'Đang đồng bộ dữ liệu',
        );

        if (difference > 10 && appAlive) {
          logd('Background', 'App is not alive, disposing resources');
          appAlive = false;
          appManager ??= AppManager(authRepo, liveRepo);
        }
      });
    }
  }
}

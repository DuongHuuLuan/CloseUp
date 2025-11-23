import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:locket_clone/app/platform/background_platform.dart';
import 'package:locket_clone/app/platform/notification_platform.dart';

Future<void> setupDI() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  await NotificationPlatform.init();
  await BackgroundPlatform.init();
}

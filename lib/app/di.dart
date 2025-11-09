import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> setupDI() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
}

import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void runDI() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
}

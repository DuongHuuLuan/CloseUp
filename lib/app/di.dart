import 'package:flutter/cupertino.dart';
import 'package:locket_clone/app/data/services/database_service.dart';

void runDI() async {
  WidgetsFlutterBinding.ensureInitialized();
  DatabaseService();
}

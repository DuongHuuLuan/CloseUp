import 'package:flutter/cupertino.dart';
import 'package:locket_clone/core/data/services/database_service.dart';

void runDI() async {
  WidgetsFlutterBinding.ensureInitialized();
  DatabaseService();
}

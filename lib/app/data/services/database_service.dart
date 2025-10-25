import 'package:locket_clone/app/core/database/app_database.dart';

class DatabaseService {
  DatabaseService._();
  static final DatabaseService I = DatabaseService._();
  factory DatabaseService() => I;

  final AppDatabase _db = AppDatabase();

  AppDatabase get db => _db;
}

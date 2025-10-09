import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:locket_clone/core/database/converters.dart';
import 'package:locket_clone/core/database/seed_database.dart';
import 'package:locket_clone/features/chat/entities/message.dart';
import 'package:locket_clone/features/friends/models/friend.dart';
import 'tables.dart';
import 'daos.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Users, Friends, Closeups, Shares, Messages],
  daos: [UsersDao, FriendsDao, CloseupsDao, SharesDao, MessagesDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
    },
    onCreate: (m) async {
      await m.createAll();
      await seedDatabase(this);
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    await dir.create(recursive: true);
    final file = File(p.join(dir.path, 'app.db'));
    return NativeDatabase.createInBackground(file);
  });
}

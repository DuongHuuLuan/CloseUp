import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:locket_clone/app/core/database/seed_database.dart';
import 'tables.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'driftbase.g.dart';

@DriftDatabase(tables: [Profiles, Relations, Posts, Shares, Messages])
class DriftBase extends _$DriftBase {
  DriftBase() : super(_openConnection());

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

import 'package:drift/drift.dart';
import 'tables.dart';

part 'driftbase.g.dart';

@DriftDatabase(tables: [Profiles, Relations, Posts, Shares, Messages])
class DriftBase extends _$DriftBase {
  DriftBase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
    },
    onCreate: (m) async {
      await m.createAll();
    },
  );
}

import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/service.dart';

class DriftShareService extends DriftService {
  DriftShareService(super.db);

  Future<void> upsert(SharesCompanion s) =>
      db.into(shares).insert(s, mode: InsertMode.insertOrReplace);
}

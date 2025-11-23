import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/service.dart';

class DriftShareService extends DriftService {
  DriftShareService(super.db);

  Stream<List<ShareData>> watchSharesByPostId(String postId) {
    try {
      return (db.select(
        db.shares,
      )..where((s) => s.postId.equals(postId))).watch();
    } catch (_) {}
    return Stream.value([]);
  }

  Future<void> upsertShare(SharesCompanion s) async {
    try {
      await db.into(shares).insertOnConflictUpdate(s);
    } catch (_) {}
  }

  Future<void> deleteById(String id) async {
    try {
      await (db.delete(shares)..where((s) => s.id.equals(id))).go();
    } catch (_) {}
  }

  Future<List<String>> getIdList() async {
    try {
      final results = await db.select(shares).get();
      return results.map((row) => row.id).toList();
    } catch (_) {}
    return [];
  }
}

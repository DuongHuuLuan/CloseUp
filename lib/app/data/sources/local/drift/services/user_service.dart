import 'package:locket_clone/app/data/sources/local/drift/base/service.dart';

class DriftUserService extends DriftService {
  DriftUserService(super.db);

  Future<void> clearUserData() async {
    try {
      db.transaction(() async {
        await db.delete(profiles).go();
        await db.delete(relations).go();
        await db.delete(posts).go();
        await db.delete(shares).go();
        await db.delete(messages).go();
      });
    } catch (_) {}
  }
}

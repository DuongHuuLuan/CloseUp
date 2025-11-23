import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/service.dart';

class DriftProfileService extends DriftService {
  DriftProfileService(super.db);

  Stream<ProfileData?> watchProfile(String id) {
    logd('DriftProfileService', 'Watching profile by id: $id');
    try {
      return (db.select(
        profiles,
      )..where((t) => t.id.equals(id))).watchSingleOrNull();
    } catch (_) {
      return Stream.value(null);
    }
  }

  Future<void> upsertProfile(ProfilesCompanion u) async {
    logd('DriftProfileService', 'Upserting profile: ${u.id.value}');
    try {
      await db.into(profiles).insertOnConflictUpdate(u);
    } catch (_) {}
  }

  Future<int> deleteById(String id) async {
    logd('DriftProfileService', 'Deleting profile: $id');
    try {
      (db.delete(profiles)..where((t) => t.id.equals(id))).go();
    } catch (_) {}
    return 0;
  }

  Future<bool> hasProfile(String id) async {
    logd('DriftProfileService', 'Checking existence of profile: $id');
    try {
      final query = db.select(profiles)..where((t) => t.id.equals(id));
      final result = await query.getSingleOrNull();
      return result != null;
    } catch (_) {}
    return false;
  }

  Future<String?> getProfileName(String id) async {
    logd('DriftProfileService', 'Getting profile name for id: $id');
    try {
      final query = db.select(profiles)..where((t) => t.id.equals(id));
      final result = await query.getSingleOrNull();
      if (result != null) {
        return '${result.firstName} ${result.lastName}';
      }
    } catch (_) {}
    return null;
  }

  Future<List<String>> getIdList() async {
    logd('DriftProfileService', 'Getting profile id list');
    try {
      final query = db.select(profiles);
      final result = await query.get();
      return result.map((e) => e.id).toList();
    } catch (_) {}
    return [];
  }
}

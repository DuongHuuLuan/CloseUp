import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/service.dart';

class DriftProfileService extends DriftService {
  DriftProfileService(super.db);

  Future<void> upsertProfile(ProfilesCompanion u) async {
    await db.into(profiles).insert(u, mode: InsertMode.insertOrReplace);
  }

  Stream<ProfileData?> watchById(String id) {
    return (db.select(
      profiles,
    )..where((t) => t.id.equals(id))).watchSingleOrNull();
  }

  Stream<ProfileData?> watchByProfilename(String profilename) {
    return (db.select(
      profiles,
    )..where((t) => t.username.equals(profilename))).watchSingleOrNull();
  }

  Future<int> updateName({
    required String id,
    required String newFirstName,
    required String newLastName,
  }) async {
    return (db.update(profiles)..where((t) => t.id.equals(id))).write(
      ProfilesCompanion(
        firstName: Value(newFirstName),
        lastName: Value(newLastName),
      ),
    );
  }

  Future<int> updateProfilename(String id, String newProfilename) async {
    return (db.update(profiles)..where((t) => t.id.equals(id))).write(
      ProfilesCompanion(username: Value(newProfilename)),
    );
  }

  Future<int> deleteById(String id) =>
      (db.delete(profiles)..where((t) => t.id.equals(id))).go();
}

import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';

class DriftUserService {
  final DriftBase db;
  final $UsersTable users;

  DriftUserService(this.db) : users = db.users;

  Future<void> upsertUser(UsersCompanion u) async {
    await db.into(users).insert(u, mode: InsertMode.insertOrReplace);
  }

  Stream<UserData?> watchById(String id) {
    return (db.select(
      users,
    )..where((t) => t.id.equals(id))).watchSingleOrNull();
  }

  Stream<UserData?> watchByUsername(String username) {
    return (db.select(
      users,
    )..where((t) => t.username.equals(username))).watchSingleOrNull();
  }

  Future<int> updateName({
    required String id,
    required String newFirstName,
    required String newLastName,
  }) async {
    return (db.update(users)..where((t) => t.id.equals(id))).write(
      UsersCompanion(
        firstName: Value(newFirstName),
        lastName: Value(newLastName),
      ),
    );
  }

  Future<int> updateUsername(String id, String newUsername) async {
    return (db.update(users)..where((t) => t.id.equals(id))).write(
      UsersCompanion(username: Value(newUsername)),
    );
  }

  Future<int> deleteById(String id) =>
      (db.delete(users)..where((t) => t.id.equals(id))).go();
}

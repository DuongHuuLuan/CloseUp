import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';

class DriftShareService {
  final DriftBase db;
  final $SharesTable shares;
  final $PostsTable posts;
  final $UsersTable users;

  DriftShareService(this.db)
    : shares = db.shares,
      posts = db.posts,
      users = db.users;

  Future<void> upsert(SharesCompanion s) =>
      db.into(shares).insert(s, mode: InsertMode.insertOrReplace);
}

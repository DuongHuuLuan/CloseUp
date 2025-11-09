import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';

class LocalShareService {
  final DriftBase db;
  final $SharesTable shares;
  final $PostsTable posts;
  final $ProfilesTable profiles;

  LocalShareService(this.db)
    : shares = db.shares,
      posts = db.posts,
      profiles = db.profiles;

  Future<void> upsert(SharesCompanion s) =>
      db.into(shares).insert(s, mode: InsertMode.insertOrReplace);
}

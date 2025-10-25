import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';

class DriftPostService {
  final DriftBase db;
  final $PostsTable posts;
  final $SharesTable shares;
  final $UsersTable users;

  DriftPostService(this.db)
    : posts = db.posts,
      shares = db.shares,
      users = db.users;

  Future<void> upsert(PostsCompanion c) =>
      db.into(posts).insert(c, mode: InsertMode.insertOrReplace);

  Stream<List<({PostData post, UserData user, List<ShareData> shares})>>
  watchPostsSent(String userId) {
    final q =
        db.select(posts).join([
            innerJoin(users, users.id.equalsExp(posts.posterId)),
            leftOuterJoin(shares, shares.postId.equalsExp(posts.id)),
          ])
          ..orderBy([OrderingTerm.desc(posts.createdAt)])
          ..groupBy([posts.id]);
    return q.watch().map((rows) {
      final Map<String, (PostData, UserData, List<ShareData>)> grouped = {};

      for (final row in rows) {
        final post = row.readTable(posts);
        final user = row.readTable(users);
        final share = row.readTableOrNull(shares);
        final entry = grouped.putIfAbsent(post.id, () => (post, user, []));
        if (share != null) entry.$3.add(share);
      }

      return grouped.values.map((r) {
        return (post: r.$1, user: r.$2, shares: r.$3);
      }).toList();
    });
  }

  Stream<List<({PostData post, UserData user, ShareData share})>>
  watchPostsReceived(String userId) {
    final q =
        (db.select(shares)..where((s) => s.receiverId.equals(userId))).join([
          innerJoin(posts, posts.id.equalsExp(shares.postId)),
          innerJoin(users, users.id.equalsExp(posts.posterId)),
        ])..orderBy([OrderingTerm.desc(posts.createdAt)]);

    return q.watch().map(
      (rows) => rows
          .map(
            (r) => (
              post: r.readTable(posts),
              user: r.readTable(users),
              share: r.readTable(shares),
            ),
          )
          .toList(),
    );
  }
}

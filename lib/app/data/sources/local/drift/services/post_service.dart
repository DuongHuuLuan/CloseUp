import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';

class LocalPostService {
  final DriftBase db;
  final $PostsTable posts;
  final $SharesTable shares;
  final $ProfilesTable profiles;

  LocalPostService(this.db)
    : posts = db.posts,
      shares = db.shares,
      profiles = db.profiles;

  Future<void> upsert(PostsCompanion c) =>
      db.into(posts).insert(c, mode: InsertMode.insertOrReplace);

  Stream<List<({PostData post, ProfileData profile, List<ShareData> shares})>>
  watchPostsSent(String profileId) {
    final q =
        db.select(posts).join([
            innerJoin(profiles, profiles.id.equalsExp(posts.posterId)),
            leftOuterJoin(shares, shares.postId.equalsExp(posts.id)),
          ])
          ..orderBy([OrderingTerm.desc(posts.createdAt)])
          ..groupBy([posts.id]);
    return q.watch().map((rows) {
      final Map<String, (PostData, ProfileData, List<ShareData>)> grouped = {};

      for (final row in rows) {
        final post = row.readTable(posts);
        final profile = row.readTable(profiles);
        final share = row.readTableOrNull(shares);
        final entry = grouped.putIfAbsent(post.id, () => (post, profile, []));
        if (share != null) entry.$3.add(share);
      }

      return grouped.values.map((r) {
        return (post: r.$1, profile: r.$2, shares: r.$3);
      }).toList();
    });
  }

  Stream<List<({PostData post, ProfileData profile, ShareData share})>>
  watchPostsReceived(String profileId) {
    final q =
        (db.select(shares)..where((s) => s.receiverId.equals(profileId))).join([
          innerJoin(posts, posts.id.equalsExp(shares.postId)),
          innerJoin(profiles, profiles.id.equalsExp(posts.posterId)),
        ])..orderBy([OrderingTerm.desc(posts.createdAt)]);

    return q.watch().map(
      (rows) => rows
          .map(
            (r) => (
              post: r.readTable(posts),
              profile: r.readTable(profiles),
              share: r.readTable(shares),
            ),
          )
          .toList(),
    );
  }
}

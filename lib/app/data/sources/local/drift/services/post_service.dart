import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/service.dart';

class DriftPostService extends DriftService {
  DriftPostService(super.db);

  Future<void> upsertPost(PostsCompanion c) async {
    try {
      db.into(posts).insertOnConflictUpdate(c);
    } catch (_) {}
  }

  Stream<List<({PostData post, ProfileData user, List<ShareData> shares})>>
  watchPostsSent(String userId) {
    try {
      final q =
          db.select(posts).join([
              innerJoin(profiles, profiles.id.equalsExp(posts.posterId)),
              leftOuterJoin(shares, shares.postId.equalsExp(posts.id)),
            ])
            ..orderBy([OrderingTerm.desc(posts.createdAt)])
            ..groupBy([posts.id]);
      return q.watch().map((rows) {
        final Map<String, (PostData, ProfileData, List<ShareData>)> grouped =
            {};

        for (final row in rows) {
          final post = row.readTable(posts);
          final user = row.readTable(profiles);
          final share = row.readTableOrNull(shares);
          final entry = grouped.putIfAbsent(post.id, () => (post, user, []));
          if (share != null) entry.$3.add(share);
        }

        return grouped.values.map((r) {
          return (post: r.$1, user: r.$2, shares: r.$3);
        }).toList();
      });
    } catch (_) {}
    return Stream.value([]);
  }

  Stream<List<({PostData post, ProfileData user, ShareData share})>>
  watchPostsReceived(String userId) {
    try {
      final q =
          (db.select(shares)..where((s) => s.receiverId.equals(userId))).join([
            innerJoin(posts, posts.id.equalsExp(shares.postId)),
            innerJoin(profiles, profiles.id.equalsExp(posts.posterId)),
          ])..orderBy([OrderingTerm.desc(posts.createdAt)]);

      return q.watch().map(
        (rows) => rows
            .map(
              (r) => (
                post: r.readTable(posts),
                user: r.readTable(profiles),
                share: r.readTable(shares),
              ),
            )
            .toList(),
      );
    } catch (_) {}
    return Stream.value([]);
  }

  Future<void> deleteById(String id) async {
    try {
      await (db.delete(posts)..where((p) => p.id.equals(id))).go();
    } catch (_) {}
  }

  Future<List<String>> getIdList() async {
    try {
      final results = await db.select(posts).get();
      return results.map((row) => row.id).toList();
    } catch (_) {}
    return [];
  }
}

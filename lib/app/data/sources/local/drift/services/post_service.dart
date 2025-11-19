import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/service.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart'; // Import mappers

class DriftPostService extends DriftService {
  DriftPostService(super.db);

  Future<void> upsertPost(List<Post> postsList) async {
    await db.batch((batch) {
      batch.insertAllOnConflictUpdate(
        posts,
        postsList.map((p) => p.toRow()).toList(),
      );
    });
  }

  Stream<List<({PostData post, ProfileData user, List<ShareData> shares})>>
  watchPostsSent(String userId) {
    final q =
        db.select(posts).join([
            innerJoin(profiles, profiles.id.equalsExp(posts.posterId)),
            leftOuterJoin(shares, shares.postId.equalsExp(posts.id)),
          ])
          ..where(posts.posterId.equals(userId))
          ..orderBy([OrderingTerm.desc(posts.createdAt)]);

    return q.watch().map((rows) {
      final Map<String, (PostData, ProfileData, List<ShareData>)> grouped = {};

      for (final row in rows) {
        final post = row.readTable(posts);
        final user = row.readTable(profiles);
        final share = row.readTableOrNull(shares);

        final entry = grouped.putIfAbsent(
          post.id,
          () => (post, user, <ShareData>[]),
        );

        if (share != null) {
          entry.$3.add(share);
        }
      }

      return grouped.values
          .map((r) => (post: r.$1, user: r.$2, shares: r.$3))
          .toList();
    });
  }

  Stream<List<({PostData post, ProfileData user, ShareData share})>>
  watchPostsReceived(String userId) {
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
  }

  Future<void> deleteById(String id) async {
    await (db.delete(posts)..where((p) => p.id.equals(id))).go();
  }

  Future<List<String>> getIdList() async {
    final results = await db.select(posts).get();
    return results.map((row) => row.id).toList();
  }

  Future<void> deleteShareById(String shareId) async {
    await (db.delete(shares)..where((s) => s.id.equals(shareId))).go();
  }
}

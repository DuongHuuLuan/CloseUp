import 'package:locket_clone/core/database/daos.dart';
import 'package:locket_clone/features/home/entities/post.dart';
import 'package:locket_clone/features/home/repositories/post_repo.dart';

class PostRepoImpl implements PostRepository {
  final CloseupsDao _dao;

  PostRepoImpl(this._dao);

  @override
  Future<void> upsert(Post closeup) {
    return _dao.upsert(closeup.toCompanion());
  }

  @override
  Stream<List<Post>> watchFeedOf(String userId) {
    return _dao
        .watchFeedOf(userId)
        .map((rows) => rows.map((r) => Post.fromDb(r.$1, r.$2)).toList());
  }
}

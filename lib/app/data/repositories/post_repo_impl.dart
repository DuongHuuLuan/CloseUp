import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/services/mappers.dart';
import 'package:locket_clone/app/data/sources/local/services/post_service.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';

class PostRepoImpl implements PostRepository {
  final DriftPostService _localService;
  final String _currentUserId;

  PostRepoImpl(DriftBase localDb, this._currentUserId)
    : _localService = DriftPostService(localDb);

  @override
  Future<void> upsert(Post post) {
    return _localService.upsert(post.toData());
  }

  @override
  Stream<List<PostSentItem>> watchPostsSent() {
    return _localService
        .watchPostsSent(_currentUserId)
        .map(
          (rows) => rows
              .map(
                (r) => (
                  post: r.post.toDomain(),
                  user: r.user.toDomain(),
                  shares: r.shares.map((s) => s.toDomain()).toList(),
                ),
              )
              .toList(),
        );
  }

  @override
  Future<List<PostSentItem>> getPostsSent() {
    return watchPostsSent().first;
  }

  @override
  Stream<List<PostReceivedItem>> watchPostReceived() {
    return _localService
        .watchPostsReceived(_currentUserId)
        .map(
          (rows) => rows
              .map(
                (r) => (
                  post: r.post.toDomain(),
                  user: r.user.toDomain(),
                  share: r.share.toDomain(),
                ),
              )
              .toList(),
        );
  }

  @override
  Future<List<PostReceivedItem>> getPostReceived() {
    return watchPostReceived().first;
  }
}

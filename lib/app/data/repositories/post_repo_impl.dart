import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';

class PostRepoImpl implements PostRepository {
  final LocalDataSource _local;
  final RemoteDataSource _remote;

  PostRepoImpl(DataSource source)
    : _local = source.local,
      _remote = source.remote;

  String? get _userId => _remote.userId;

  @override
  Future<void> upsert(Post post) {
    return _local.postService.upsertPost(post.toRow());
  }

  @override
  Stream<List<PostSentItem>> watchPostsSent() {
    if (_userId == null) return Stream.value([]);
    return _local.postService
        .watchPostsSent(_userId!)
        .map(
          (rows) => rows
              .map(
                (r) => (
                  post: r.post.toPostModel(),
                  profile: r.user.toProfileModel(),
                  shares: r.shares.map((s) => s.toShareModel()).toList(),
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
    if (_userId == null) return Stream.value([]);
    return _local.postService
        .watchPostsReceived(_userId!)
        .map(
          (rows) => rows
              .map(
                (r) => (
                  post: r.post.toPostModel(),
                  profile: r.user.toProfileModel(),
                  share: r.share.toShareModel(),
                ),
              )
              .toList(),
        );
  }

  @override
  Future<List<PostReceivedItem>> getPostReceived() {
    return watchPostReceived().first;
  }

  @override
  Future<void> replyPostReceived(
    String posterId,
    String shareId,
    String content,
  ) {
    if (_userId == null) return Future.value();
    final replyMessage = Message(
      id: '',
      senderId: _userId!,
      receiverId: posterId,
      content: content,
      seen: false,
      emoji: null,
      shareId: shareId,
      available: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    return _remote.messageService.createMessage(replyMessage.toJson());
  }
}

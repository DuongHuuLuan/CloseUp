import 'dart:io';

import 'package:locket_clone/app/core/helpers/image_cache_helper.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';

class PostRepoImpl implements PostRepository {
  final LocalDataSource _local;
  final RemoteDataSource _remote;

  PostRepoImpl(DataSource source)
    : _local = source.local,
      _remote = source.remote;

  String? get _userId => _remote.userId;

  @override
  Future<Post> upsert(Post post, [File? file]) async {
    if (_userId == null) throw Exception('User is not authenticated.');

    final result = post.id == null
        ? await _remote.postService.createPost(post.toMap(), file)
        : await _remote.postService.updatePost(post.id!, post.toMap(), file);

    await syncPosts(); // cập nhật lại local
    return result;
  }

  @override
  Stream<List<PostSentItem>> watchPostsSent() {
    if (_userId == null) return Stream.value([]);

    return _local.postService.watchPostsSent(_userId!).asyncExpand((
      rows,
    ) async* {
      final processedItems = await Future.wait(
        rows.map((r) async {
          final originalPost = r.post.toPostModel();
          final originalProfile = r.user.toProfileModel();

          final cachedPostImageUrl = await cacheImageAndGetPath(
            originalPost.imageUrl,
          );
          final cachedProfileImageUrl = await cacheImageAndGetPath(
            originalProfile.avatarUrl ?? '',
          );

          return (
            post: originalPost.copyWith(imageUrl: cachedPostImageUrl),
            profile: originalProfile.copyWith(avatarUrl: cachedProfileImageUrl),
            shares: r.shares.map((s) => s.toShareModel()).toList(),
          );
        }).toList(),
      );
      yield processedItems;
    });
  }

  @override
  Future<List<PostSentItem>> getPostsSent() {
    return watchPostsSent().first;
  }

  Future<void> syncPosts() async {
    if (_userId == null) return;

    final remoteRecords = await _remote.postService.getPosts();
    if (remoteRecords != null && remoteRecords.isNotEmpty) {
      final remotePosts = remoteRecords
          .map((r) => Post.fromRecordModel(r))
          .toList();
      await _local.postService.upsertPost(remotePosts);
    }
  }

  @override
  Stream<List<PostReceivedItem>> watchPostReceived() {
    if (_userId == null) return Stream.value([]);

    return _local.postService.watchPostsReceived(_userId!).asyncExpand((
      rows,
    ) async* {
      final processedItems = await Future.wait(
        rows.map((r) async {
          final originalPost = r.post.toPostModel();
          final originalProfile = r.user.toProfileModel();

          final cachedPostImageUrl = await cacheImageAndGetPath(
            originalPost.imageUrl,
          );
          final cachedProfileImageUrl = await cacheImageAndGetPath(
            originalProfile.avatarUrl ?? '',
          );

          return (
            post: originalPost.copyWith(imageUrl: cachedPostImageUrl),
            profile: originalProfile.copyWith(avatarUrl: cachedProfileImageUrl),
            share: r.share.toShareModel(),
          );
        }).toList(),
      );
      yield processedItems;
    });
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

  @override
  Future<void> insertShare(Share share) {
    if (_userId == null) return Future.value();
    return _remote.shareService.createShare(share.toJson());
  }

  @override
  Future<void> sendEmoji(Share share, String emoji) {
    if (_userId == null || share.receiverId != _userId) return Future.value();
    final shareUpdate = share.copyWith(emoji: emoji);
    return _remote.shareService.updateShare(share.id, shareUpdate.toJson());
  }

  @override
  Future<void> deleteShare(String shareId) async {
    if (_userId == null) throw Exception('User is not authenticated.');

    await _remote.postService.deleteShare(shareId);
    await _local.postService.deleteShareById(shareId);
    await syncPosts(); // cập nhật danh sách sau khi xóa
  }

  @override
  Future<void> deleteMyPost(String postId) async {
    if (_userId == null) throw Exception('User is not authenticated.');

    await _remote.postService.deleteMyPost(postId);
    await _local.postService.deleteById(postId);

    await syncPosts(); // cập nhật lại local sau khi xóa post
  }
}

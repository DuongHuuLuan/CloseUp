import 'dart:io';

import 'package:locket_clone/app/core/helpers/image_cache_helper.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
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
  Future<void> createPost(
    String? caption,
    File? file,
    List<Profile> profiles,
  ) async {
    if (_userId == null) throw Exception('User is not authenticated.');

    final post = Post(
      id: '',
      posterId: _userId!,
      caption: caption,
      imageUrl: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final postCreated = await _remote.postService.createPost(
      post.toJson(),
      file,
    );

    if (postCreated.id.isNotEmpty) {
      for (final profile in profiles) {
        final share = Share(
          id: '',
          postId: postCreated.id,
          receiverId: profile.id,
          emoji: null,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        await _remote.shareService.createShare(share.toJson());
      }
    }
  }

  @override
  Stream<List<PostSentItem>> watchPostsSent() {
    if (_userId == null) return Stream.value([]);

    return _local.postService.watchPostsSent(_userId!).asyncExpand((
      rows,
    ) async* {
      final processedItems = await Future.wait(
        rows.map((r) async {
          final originalPost = r.post.toPost();
          final originalProfile = r.user.toProfile();

          final cachedPostImageUrl = await cacheImageAndGetPath(
            originalPost.imageUrl,
          );
          final cachedProfileImageUrl = await cacheImageAndGetPath(
            originalProfile.avatarUrl ?? '',
          );

          return (
            post: originalPost.copyWith(imageUrl: cachedPostImageUrl),
            profile: originalProfile.copyWith(avatarUrl: cachedProfileImageUrl),
            shares: r.shares.map((s) => s.toShare()).toList(),
          );
        }).toList(),
      );
      yield processedItems;
    });
  }

  @override
  Future<List<PostSentItem>> getPostsSent() {
    return watchPostsSent().last;
  }

  @override
  Stream<List<PostReceivedItem>> watchPostReceived() {
    if (_userId == null) return Stream.value([]);

    return _local.postService.watchPostsReceived(_userId!).asyncExpand((
      rows,
    ) async* {
      final processedItems = await Future.wait(
        rows.map((r) async {
          final originalPost = r.post.toPost();
          final originalProfile = r.user.toProfile();

          final cachedPostImageUrl = await cacheImageAndGetPath(
            originalPost.imageUrl,
          );
          final cachedProfileImageUrl = await cacheImageAndGetPath(
            originalProfile.avatarUrl ?? '',
          );

          return (
            post: originalPost.copyWith(imageUrl: cachedPostImageUrl),
            profile: originalProfile.copyWith(avatarUrl: cachedProfileImageUrl),
            share: r.share.toShare(),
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
  Future<void> deleteMyPost(String postId) async {
    if (_userId == null) throw Exception('User is not authenticated.');
    await _remote.postService.deleteMyPost(postId);
  }
}

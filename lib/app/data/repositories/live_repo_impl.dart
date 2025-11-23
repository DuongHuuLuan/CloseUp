import 'package:locket_clone/app/platform/background_platform.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/repositories/live_repo.dart';
import 'package:locket_clone/app/platform/notification_platform.dart';

class LiveRepoImpl implements LiveRepository {
  final LocalDataSource _local;
  final RemoteDataSource _remote;

  LiveRepoImpl(DataSource source)
    : _local = source.local,
      _remote = source.remote;

  String? get _userId => _remote.userId;
  bool _isSyncing = false;

  @override
  void init() {
    _subscribeFirstTime();
  }

  void _subscribeFirstTime() {
    logd('LiveRepoImpl', 'Subscribing first time');

    _subscribeProfiles();
    _subscribeRelations();
    _subscribePosts();
    _subscribeShares();
    _subscribeMessages();
    _subscribeRealTime();
  }

  void _subscribeRealTime() {
    _remote.realtimeService.subscribeRealtime(() {
      _syncData();
    });
  }

  void _subscribeProfiles() {
    if (_userId == null) return;
    _remote.realtimeService.subscribeProfiles((action, record) async {
      switch (action) {
        case 'create':
        case 'update':
          if (record != null) {
            logd('LiveRepoImpl', 'Profile updated: ${record.id}');
            await _local.profileService.upsertProfile(
              record.toProfile().toRow(),
            );
          }
          break;
        case 'delete':
          if (record != null) {
            logd('LiveRepoImpl', 'Profile deleted: ${record.id}');
            await _local.profileService.deleteById(record.id);
          }
          break;
      }
    });
  }

  void _subscribeRelations() {
    if (_userId == null) return;
    _remote.realtimeService.subscribeRelations((action, record) async {
      final relation = record?.toRelation();
      Relation? beforeRelation;

      logd('LiveRepoImpl', 'Relation $action: ${relation?.id}');

      switch (action) {
        case 'create':
        case 'update':
          if (relation != null) {
            logd('LiveRepoImpl', 'UserId: $_userId');

            final partnerId = relation.aUserId == _userId
                ? relation.bUserId
                : relation.aUserId;

            final profile = await _remote.profileService
                .getProfile(partnerId)
                .then((value) => value?.toProfile());

            beforeRelation = await _local.relationService
                .getById(relation.id)
                .then((value) => value?.toRelation());

            if (profile != null) {
              await _local.profileService.upsertProfile(profile.toRow());
              await _local.relationService.upsert(relation.toRow());
            }
          }
          break;
        case 'delete':
          if (record != null) {
            await _local.relationService.deleteById(record.id);
          }
          break;
      }

      if (relation != null) {
        String? content;

        bool isAUser = relation.aUserId == _userId;
        bool isBUser = relation.bUserId == _userId;

        final sender = await _local.profileService.getProfileName(
          isAUser ? relation.bUserId : relation.aUserId,
        );

        if (action == 'create') {
          bool isARequest = relation.status == RelationStatus.aRequest;
          bool isBRequest = relation.status == RelationStatus.bRequest;
          if (isAUser && isBRequest || isBUser && isARequest) {
            content = 'Đã gửi cho bạn một lời mời kết bạn';
          }
        } else if (action == 'update' &&
            beforeRelation != null &&
            relation.status == RelationStatus.accepted) {
          bool isARequest = beforeRelation.status == RelationStatus.aRequest;
          bool isBRequest = beforeRelation.status == RelationStatus.bRequest;
          if (isAUser && isARequest || isBUser && isBRequest) {
            content = 'Đã chấp nhận lời mời kết bạn của bạn';
          }
        }

        if (sender != null && content != null) {
          NotificationPlatform.show(sender: sender, content: content);
        }
      }
    });
  }

  void _subscribePosts() {
    if (_userId == null) return;
    _remote.realtimeService.subscribePosts((action, record) async {
      final post = record?.toPost();

      switch (action) {
        case 'create':
        case 'update':
          if (post != null) {
            logd('LiveRepoImpl', 'Post updated: ${post.id}');
            await _local.postService.upsertPost(post.toRow());
          }
          break;
        case 'delete':
          if (post != null) {
            await _local.postService.deleteById(post.id);
          }
          break;
      }
    });
  }

  void _subscribeShares() {
    if (_userId == null) return;
    _remote.realtimeService.subscribeShares((action, record) async {
      final share = record?.toShare();
      Post? post;

      switch (action) {
        case 'create':
        case 'update':
          if (share != null) {
            post = await _remote.postService
                .getPost(share.postId)
                .then((value) => value?.toPost());

            if (post != null) {
              await _local.postService.upsertPost(post.toRow());
              await _local.shareService.upsertShare(share.toRow());
            }
          }
          break;
        case 'delete':
          if (share != null) {
            await _local.shareService.deleteById(share.id);
          }
          break;
      }

      if (share != null && post != null) {
        String? sender;
        String? content;

        if (action == 'create' && share.receiverId == _userId) {
          sender = await _local.profileService.getProfileName(post.posterId);
          content = 'Đã chia sẻ cho bạn một bài viết';
        } else if (action == 'update' &&
            post.posterId == _userId &&
            share.emoji != null) {
          sender = await _local.profileService.getProfileName(share.receiverId);
          content = 'Đã thả cảm xúc ${share.emoji} cho bài viết của bạn';
        }

        if (sender != null && content != null) {
          NotificationPlatform.show(sender: sender, content: content);
        }
      }
    });
  }

  void _subscribeMessages() {
    if (_userId == null) return;
    _remote.realtimeService.subscribeMessages((action, record) async {
      final message = record?.toMessage();

      switch (action) {
        case 'create':
        case 'update':
          if (message != null) {
            await _local.messageService.upsertMessage(message.toRow());
          }
          break;
        case 'delete':
          if (message != null) {
            await _local.messageService.deleteById(message.id);
          }
          break;
      }

      final isPartner = message != null && message.senderId != _userId;
      final isAvailable = message != null && message.available;

      if (isPartner && isAvailable) {
        final sender = await _local.profileService.getProfileName(
          message.senderId,
        );
        String? content;

        if (action == 'create') {
          content = 'Đã gửi tin nhắn: ${message.content}';
        } else if (action == 'update' &&
            message.senderId == _userId &&
            message.emoji != null) {
          content = 'Đã thả cảm xúc ${message.emoji} cho tin nhắn của bạn';
        }

        if (sender != null && content != null) {
          NotificationPlatform.show(sender: sender, content: content);
        }
      }
    });
  }

  Future<void> _unsubscribeAll() async {
    await _remote.realtimeService.unsubscribeRealtime();
    await _remote.realtimeService.unsubscribeProfiles();
    await _remote.realtimeService.unsubscribeRelations();
    await _remote.realtimeService.unsubscribePosts();
    await _remote.realtimeService.unsubscribeShares();
    await _remote.realtimeService.unsubscribeMessages();
  }

  void _syncData() async {
    if (_isSyncing) return;
    _isSyncing = true;

    logd('LiveRepoImpl', 'Syncing data');

    await _syncProfiles();
    await _syncRelation();
    await _syncPosts();
    await _syncShares();
    await _syncMessages();

    _isSyncing = false;
  }

  Future<void> _syncProfiles() async {
    if (_userId == null) return;

    final profiles = await _remote.profileService.getProfiles();

    if (profiles == null) return;

    final oldProfileIds = await _local.profileService.getIdList();

    for (final profile in profiles) {
      logd('LiveRepoImpl', 'Sync profile: ${profile.id}');
      final profileModel = profile.toProfile();
      await _local.profileService.upsertProfile(profileModel.toRow());
      oldProfileIds.remove(profileModel.id);
    }

    for (final obsoleteId in oldProfileIds) {
      await _local.profileService.deleteById(obsoleteId);
    }
  }

  Future<void> _syncRelation() async {
    if (_userId == null) return;

    final relations = await _remote.relationService.getRelations(_userId!);

    if (relations == null) return;

    for (final relation in relations) {
      await _local.relationService.upsert(relation.toRelation().toRow());
    }
  }

  Future<void> _syncPosts() async {
    if (_userId == null) return;

    final posts = await _remote.postService.getPosts();

    if (posts == null) return;

    final oldPostIds = await _local.postService.getIdList();

    for (final post in posts) {
      logd('LiveRepoImpl', 'Sync post: ${post.id}');
      await _local.postService.upsertPost(post.toPost().toRow());
      oldPostIds.remove(post.id);
    }

    for (final obsoleteId in oldPostIds) {
      await _local.postService.deleteById(obsoleteId);
    }
  }

  Future<void> _syncShares() async {
    if (_userId == null) return;

    final shares = await _remote.shareService.getShares();

    if (shares == null) return;

    for (final share in shares) {
      logd('LiveRepoImpl', 'Sync share: ${share.id}');
      await _local.shareService.upsertShare(share.toShare().toRow());
    }
  }

  Future<void> _syncMessages() async {
    if (_userId == null) return;

    final messages = await _remote.messageService.getMessages();

    if (messages == null) return;

    for (final message in messages) {
      logd('LiveRepoImpl', 'Sync message: ${message.id}');
      await _local.messageService.upsertMessage(message.toMessage().toRow());
    }
  }

  @override
  void dispose() {
    _unsubscribeAll();
  }
}

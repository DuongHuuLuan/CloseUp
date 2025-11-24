import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/domain/repositories/share_repo.dart';

class HomeViewModel extends ChangeNotifier {
  final PostRepository postRepo;
  final ShareRepository shareRepo;
  final RelationRepository relationRepo;
  final ProfileRepository profileRepo;

  StreamSubscription<List<PostReceivedItem>>? _receivedSubscription;
  StreamSubscription<List<PostSentItem>>? _sentSubscription;
  StreamSubscription<List<RelationItem>>? _relationSubscription;

  List<PostReceivedItem> _receivedPosts = [];
  List<PostReceivedItem> get receivedPosts => _receivedPosts;

  List<PostSentItem> _sentPosts = [];
  List<PostSentItem> get sentPosts => _sentPosts;

  List<dynamic> _allPosts = [];
  List<dynamic> get allPosts => _allPosts;

  List<RelationItem> _friend = [];
  List<RelationItem> get friends => _friend;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final Map<String, Profile?> _profileCache = {};
  final Map<String, Future<Profile?>> _inFlightProfileRequests = {};

  HomeViewModel(
    this.postRepo,
    this.shareRepo,
    this.relationRepo,
    this.profileRepo,
  ) {
    _setupSubscriptions();
    load();
  }

  List<T> _filterAndLimitByShareId<T>(
    List<T> items,
    DateTime Function(T) getCreatedAt,
  ) {
    final threeDaysAgo = DateTime.now().subtract(const Duration(days: 3));

    final filtered =
        items.where((item) => getCreatedAt(item).isAfter(threeDaysAgo)).toList()
          ..sort((a, b) => getCreatedAt(b).compareTo(getCreatedAt(a)));

    return filtered.take(15).toList();
  }

  void _setupSubscriptions() {
    _sentSubscription?.cancel();
    _receivedSubscription?.cancel();
    _relationSubscription?.cancel();

    // Theo dõi bạn bè
    _relationSubscription = relationRepo.watchRelations().listen((event) {
      _friend = event
          .where((item) => item.relation.status == RelationStatus.accepted)
          .toList();
      notifyListeners();
    });

    // Theo dõi bài gửi đi
    _sentSubscription = postRepo.watchPostsSent().listen((event) {
      _sentPosts = _filterAndLimitByShareId(
        event,
        (item) => item.post.createdAt,
      );
      _updateAllPosts();
    });

    _receivedSubscription = postRepo.watchPostReceived().listen((event) {
      _receivedPosts = _filterAndLimitByShareId(
        event,
        (item) => item.post.createdAt,
      );

      _updateAllPosts();
    });
  }

  void _updateAllPosts() {
    final List<dynamic> all = [];

    all.addAll(_receivedPosts);

    for (var item in _sentPosts) {
      final alreadyExists = all.any((e) => e.post.id == item.post.id);
      if (!alreadyExists) all.add(item);
    }

    all.sort((a, b) => b.post.createdAt.compareTo(a.post.createdAt));

    _allPosts = all;
    updateNewPosts(_sentPosts, _receivedPosts);

    notifyListeners();
  }

  Future<void> load() async {
    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();

    try {
      final relations = await relationRepo.getRelations();
      _friend = relations
          .where((item) => item.relation.status == RelationStatus.accepted)
          .toList();
      _updateAllPosts();
    } catch (e) {
      debugPrint('HomeViewModel.load() error: $e');
    } finally {
      _isLoading = false;
      updateNewPosts(_sentPosts, _receivedPosts);
      notifyListeners();
    }
  }

  Future<void> sendEmoji(Share share, String emoji) async {
    await shareRepo.sendEmoji(share, emoji);
  }

  Future<void> replyPostReceived(
    String posterId,
    String shareId,
    String content,
  ) async {
    await shareRepo.replyPostReceived(posterId, shareId, content);
  }

  Future<void> deleteShare(String shareId) async {
    try {
      await shareRepo.deleteShare(shareId);

      _setupSubscriptions();
      await load();

      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteMyPost(String postId) async {
    try {
      await postRepo.deleteMyPost(postId);

      _setupSubscriptions();
      await load();

      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  @override
  void dispose() {
    _receivedSubscription?.cancel();
    _sentSubscription?.cancel();
    _relationSubscription?.cancel();
    super.dispose();
  }

  Profile? getProfileCached(String id) => _profileCache[id];

  Future<Profile?> fetchProfile(String id) {
    if (_profileCache.containsKey(id)) {
      return Future.value(_profileCache[id]);
    }

    if (_inFlightProfileRequests.containsKey(id)) {
      return _inFlightProfileRequests[id]!;
    }

    final future = profileRepo
        .getProfile(id)
        .then((p) {
          _profileCache[id] = p;
          _inFlightProfileRequests.remove(id);

          return p;
        })
        .catchError((e) {
          _inFlightProfileRequests.remove(id);

          return null;
        });

    _inFlightProfileRequests[id] = future;
    return future;
  }

  Future<String> getDisplayName(String id) async {
    try {
      final profile = await profileRepo.getProfile(id);
      if (profile == null) return id;

      final name = '${profile.firstName} ${profile.lastName}'.trim();
      return name.isNotEmpty ? name : (profile.username);
    } catch (e) {
      return id;
    }
  }

  DateTime? _lastActiveTime;
  int _newCount = 0;
  bool _isPostLoading = true;

  int get newCount => _newCount;
  bool get isPostLoading => _isPostLoading;

  void markActive() {
    _lastActiveTime = DateTime.now();
    _newCount = 0;
    notifyListeners();
  }

  void updateNewPosts(
    List<PostSentItem> sentPosts,
    List<PostReceivedItem> receivedPosts,
  ) {
    final allPosts = <dynamic>[...sentPosts, ...receivedPosts];

    int calculatedNewPosts = 0;

    if (_lastActiveTime == null) {
      calculatedNewPosts = allPosts.length;
    } else {
      calculatedNewPosts = allPosts.where((item) {
        final createdAt = item.post.createdAt;
        final isNew = createdAt.isAfter(_lastActiveTime!);

        return isNew;
      }).length;
    }

    bool changed = false;
    if (_newCount != calculatedNewPosts) {
      _newCount = calculatedNewPosts;

      changed = true;
    }

    if (_isPostLoading) {
      _isPostLoading = false;
      changed = true;
    }

    if (changed) {
      notifyListeners();
    }
  }
}

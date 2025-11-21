import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locket_clone/app/data/repositories/profile_repo_impl.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/presentation/home/views/helper/new_posts_notifier.dart';

class HomeViewModel extends ChangeNotifier {
  final PostRepository postRepo;
  final RelationRepository relationRepo;
  final NewPostsNotifier newPostsNotifier;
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

  // ----- Profile cache & in-flight map -----
  final Map<String, Profile?> _profileCache = {};
  final Map<String, Future<Profile?>> _inFlightProfileRequests = {};

  HomeViewModel(
    this.postRepo,
    this.relationRepo,
    this.newPostsNotifier,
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
      debugPrint('🚀 [RECEIVED raw] count=${event.length}');
      for (var e in event) {
        debugPrint(
          '   postId=${e.post.id}, receiverId=${e.share.receiverId}, postCreated=${e.post.createdAt}',
        );
      }

      _receivedPosts = _filterAndLimitByShareId(
        event,
        (item) => item.post.createdAt,
      );

      debugPrint(
        '🚀 [_receivedPosts after filter] count=${_receivedPosts.length}',
      );
      _updateAllPosts();
    });
  }

  void _updateAllPosts() {
    final List<dynamic> all = [];

    // Thêm tất cả bài nhận được
    all.addAll(_receivedPosts);

    // Thêm bài gửi đi mà chưa có trong all
    for (var item in _sentPosts) {
      final alreadyExists = all.any((e) => e.post.id == item.post.id);
      if (!alreadyExists) all.add(item);
    }

    all.sort((a, b) => b.post.createdAt.compareTo(a.post.createdAt));

    _allPosts = all;
    newPostsNotifier.updateNewPosts(_sentPosts, _receivedPosts);
    debugPrint(
      '🚀 [HomeViewModel] _updateAllPosts: _allPosts.length = ${_allPosts.length}',
    );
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
      newPostsNotifier.updateNewPosts(_sentPosts, _receivedPosts);
      notifyListeners();
    }
  }

  Future<void> deleteShare(String shareId) async {
    try {
      debugPrint('🚀 [HomeViewModel] Deleting share with ID: $shareId');
      debugPrint(
        '🚀 [HomeViewModel] _allPosts.length before deleteShare: ${_allPosts.length}',
      );
      await postRepo.deleteShare(shareId);
      debugPrint(
        '🚀 [HomeViewModel] Share deleted from repo. Recalculating posts...',
      );

      _setupSubscriptions();
      await load();
      debugPrint(
        '🚀 [HomeViewModel] _allPosts.length after deleteShare and load: ${_allPosts.length}',
      );
      notifyListeners();
      debugPrint(
        '🚀 [HomeViewModel] notifyListeners() called after deleteShare',
      );
    } catch (e) {
      debugPrint('HomeViewModel.deleteShare() error: $e');
      rethrow;
    }
  }

  Future<void> deleteMyPost(String postId) async {
    try {
      debugPrint('🚀 [HomeViewModel] Deleting my post with ID: $postId');
      debugPrint(
        '🚀 [HomeViewModel] _allPosts.length before deleteMyPost: ${_allPosts.length}',
      );
      await postRepo.deleteMyPost(postId);
      debugPrint(
        '🚀 [HomeViewModel] My post deleted from repo. Recalculating posts...',
      );

      _setupSubscriptions();
      await load();
      debugPrint(
        '🚀 [HomeViewModel] _allPosts.length after deleteMyPost and load: ${_allPosts.length}',
      );
      notifyListeners();
      debugPrint(
        '🚀 [HomeViewModel] notifyListeners() called after deleteMyPost',
      );
    } catch (e) {
      debugPrint('HomeViewModel.deleteMyPost() error: $e');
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

  // -----------------------
  // Profile related methods (MVVM)
  // -----------------------

  /// Trả về profile đã cache (nếu có) hoặc null nếu chưa có.
  Profile? getProfileCached(String id) => _profileCache[id];

  /// Trả về Future<Profile?>; nếu đã có in-flight request thì trả lại chính Future đó (de-dupe).
  Future<Profile?> fetchProfile(String id) {
    // nếu đã cache thì trả về ngay
    if (_profileCache.containsKey(id)) {
      return Future.value(_profileCache[id]);
    }

    // nếu đang có request thì trả lại Future đang chạy
    if (_inFlightProfileRequests.containsKey(id)) {
      return _inFlightProfileRequests[id]!;
    }

    // khởi tạo request và lưu vào in-flight map
    final future = profileRepo
        .getProfile(id)
        .then((p) {
          _profileCache[id] = p;
          _inFlightProfileRequests.remove(id);
          // không gọi notifyListeners() cho mỗi profile riêng lẻ để tránh re-build quá mức,
          // nhưng nếu bạn muốn UI cập nhật tự động khi profile về thì uncomment dòng sau:
          // notifyListeners();
          return p;
        })
        .catchError((e) {
          _inFlightProfileRequests.remove(id);
          debugPrint('HomeViewModel.fetchProfile error for $id: $e');
          return null;
        });

    _inFlightProfileRequests[id] = future;
    return future;
  }

  /// Helper trả về tên hiển thị (String). Luôn trả Future để view xử lý async.
  Future<String> getDisplayName(String id) async {
    // Kiểm tra cache trước
    final cached = getProfileCached(id);
    if (cached != null) {
      final name = '${cached.firstName ?? ''} ${cached.lastName ?? ''}'.trim();
      return name.isNotEmpty ? name : (cached.username ?? id);
    }

    final profile = await fetchProfile(id);
    if (profile == null) return id;
    final name = '${profile.firstName ?? ''} ${profile.lastName ?? ''}'.trim();
    return name.isNotEmpty ? name : (profile.username ?? id);
  }
}

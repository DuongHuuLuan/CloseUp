import 'dart:async';
import 'dart:io';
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

  // ----- Profile cache & in-flight map -----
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
    updateNewPosts(_sentPosts, _receivedPosts);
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
      debugPrint('🚀 [HomeViewModel] Deleting share with ID: $shareId');
      debugPrint(
        '🚀 [HomeViewModel] _allPosts.length before deleteShare: ${_allPosts.length}',
      );
      await shareRepo.deleteShare(shareId);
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

  Future<String> getDisplayName(String id) async {
    try {
      final profile = await profileRepo.getProfile(id);
      if (profile == null) return id;

      final name = '${profile.firstName ?? ''} ${profile.lastName ?? ''}'
          .trim();
      return name.isNotEmpty ? name : (profile.username ?? id);
    } catch (e) {
      debugPrint('Error fetching profile for $id: $e');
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
    // _isLoading được khởi tạo là true.
    // Nó sẽ được đặt thành false sau khi tính toán lần đầu tiên.

    final allPosts = <dynamic>[...sentPosts, ...receivedPosts];
    debugPrint(
      'NewPostsNotifier: updateNewPosts received ${allPosts.length} total posts.',
    );
    debugPrint('NewPostsNotifier: _lastActiveTime is $_lastActiveTime');

    int calculatedNewPosts = 0;

    if (_lastActiveTime == null) {
      // Nếu chưa bao giờ được đánh dấu là active, tất cả các bài đăng hiện tại đều được coi là mới
      calculatedNewPosts = allPosts.length;
    } else {
      // Ngược lại, đếm các bài đăng được tạo sau thời gian active cuối cùng
      calculatedNewPosts = allPosts.where((item) {
        final createdAt = item.post.createdAt;
        final isNew = createdAt.isAfter(_lastActiveTime!);
        debugPrint(
          '  Post ID: ${item.post.id}, CreatedAt: $createdAt, IsAfterLastActive: $isNew',
        );
        return isNew;
      }).length;
    }

    debugPrint('NewPostsNotifier: Calculated new posts: $calculatedNewPosts');

    bool changed = false;
    if (_newCount != calculatedNewPosts) {
      _newCount = calculatedNewPosts;
      debugPrint('NewPostsNotifier: _newCount updated to $_newCount');
      changed = true;
    } else {
      debugPrint('NewPostsNotifier: _newCount remains $_newCount');
    }

    // Đặt _isLoading thành false sau khi tính toán lần đầu hoặc nếu nó đang tải
    if (_isPostLoading) {
      _isPostLoading = false;
      changed = true;
    }

    if (changed) {
      notifyListeners(); // Chỉ thông báo nếu _newCount hoặc _isLoading thay đổi
    }
  }
}

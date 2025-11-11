import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/presentation/home/views/helper/new_posts_notifier.dart';

class HomeViewModel extends ChangeNotifier {
  final PostRepository postRepo;
  final RelationRepository relationRepo;
  final NewPostsNotifier newPostsNotifier;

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

  HomeViewModel(this.postRepo, this.relationRepo, this.newPostsNotifier) {
    _setupSubscriptions();
    load();
  }

  // === LỌC + GIỚI HẠN THEO share.id (lấy từ share đầu tiên) ===
  List<T> _filterAndLimitByShareId<T>(
    List<T> items,
    DateTime Function(T) getCreatedAt,
    String? Function(T) getPrimaryShareId,
  ) {
    final now = DateTime.now();
    final threeDaysAgo = now.subtract(const Duration(days: 3));
    final Map<String, T> latestByShareId = {};

    for (var item in items) {
      final shareId = getPrimaryShareId(item);
      if (shareId == null || shareId.trim().isEmpty) continue;

      final createdAt = getCreatedAt(item);
      if (!createdAt.isAfter(threeDaysAgo)) continue;

      final existing = latestByShareId[shareId];
      if (existing == null || createdAt.isAfter(getCreatedAt(existing))) {
        latestByShareId[shareId] = item;
      }
    }

    final filtered = latestByShareId.values.toList()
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
        (item) => item.shares.isNotEmpty ? item.shares.first.id : null,
      );
      _updateAllPosts();
    });

    // Theo dõi bài nhận được
    _receivedSubscription = postRepo.watchPostReceived().listen((event) {
      _receivedPosts = _filterAndLimitByShareId(
        event,
        (item) => item.post.createdAt,
        (item) => item.share.id,
      );
      _updateAllPosts();
    });
  }

  void _updateAllPosts() {
    final Map<String, dynamic> uniqueByShareId = {};

    // Ưu tiên PostReceivedItem
    for (var item in _receivedPosts) {
      final shareId = item.share.id;
      if (shareId != null && !uniqueByShareId.containsKey(shareId)) {
        uniqueByShareId[shareId] = item;
      }
    }

    // Thêm PostSentItem nếu chưa có (dùng share đầu tiên)
    for (var item in _sentPosts) {
      if (item.shares.isEmpty) continue;
      final shareId = item.shares.first.id;
      if (shareId != null && !uniqueByShareId.containsKey(shareId)) {
        uniqueByShareId[shareId] = item;
      }
    }

    // Sắp xếp theo post.createdAt
    final sorted = uniqueByShareId.values.toList()
      ..sort((a, b) => b.post.createdAt.compareTo(a.post.createdAt));

    _allPosts = sorted;
    newPostsNotifier.updateNewPosts(_sentPosts, _receivedPosts);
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
      // Không cần gọi getPostsSent() và getPostReceived() ở đây
      // vì các stream subscriptions trong _setupSubscriptions() sẽ xử lý việc này
      // và kích hoạt _updateAllPosts() khi có dữ liệu.
      _updateAllPosts();
    } catch (e) {
      debugPrint('HomeViewModel.load() error: $e');
    } finally {
      _isLoading = false;
      newPostsNotifier.updateNewPosts(_sentPosts, _receivedPosts);
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _receivedSubscription?.cancel();
    _sentSubscription?.cancel();
    _relationSubscription?.cancel();
    super.dispose();
  }
}

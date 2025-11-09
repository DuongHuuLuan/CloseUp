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
    // THÊM tham số
    _setupSubscriptions();
    load();
  }

  // === LỌC + GIỚI HẠN TRƯỚC KHI GÁN ===
  List<T> _filterAndLimit<T>(List<T> items, DateTime Function(T) getCreatedAt) {
    final now = DateTime.now();
    final threeDaysAgo = now.subtract(const Duration(days: 3));

    return items
        .where((item) => getCreatedAt(item).isAfter(threeDaysAgo))
        .toList()
      ..sort((a, b) => getCreatedAt(b).compareTo(getCreatedAt(a)))
      ..take(15).toList();
  }

  void _setupSubscriptions() {
    _sentSubscription?.cancel();
    _receivedSubscription?.cancel();

    _relationSubscription = relationRepo.watchRelations().listen((event) {
      _friend = event
          .takeWhile((item) => item.relation.status == RelationStatus.accepted)
          .toList();
    });

    _sentSubscription = postRepo.watchPostsSent().listen((event) {
      // LỌC NGAY TẠI ĐÂY
      _sentPosts = _filterAndLimit(event, (item) => item.post.createdAt);
      _updateAllPosts();
    });

    _receivedSubscription = postRepo.watchPostReceived().listen((event) {
      // LỌC NGAY TẠI ĐÂY
      _receivedPosts = _filterAndLimit(event, (item) => item.post.createdAt);
      _updateAllPosts();
    });
  }

  void _updateAllPosts() {
    final List<dynamic> combined = [..._sentPosts, ..._receivedPosts];

    // Sắp xếp lại lần cuối (mới nhất trước)
    combined.sort((a, b) {
      final DateTime timeA = a is PostSentItem
          ? a.post.createdAt
          : a.post.createdAt;
      final DateTime timeB = b is PostSentItem
          ? b.post.createdAt
          : b.post.createdAt;
      return timeB.compareTo(timeA);
    });

    // LẠI LỌC + GIỚI HẠN MỘT LẦN NỮA ĐỂ CHẮC CHẮN
    final now = DateTime.now();
    final threeDaysAgo = now.subtract(const Duration(days: 3));

    final filtered = combined
        .where((item) {
          final DateTime createdAt = item is PostSentItem
              ? item.post.createdAt
              : item.post.createdAt;
          return createdAt.isAfter(threeDaysAgo);
        })
        .take(15)
        .toList();

    _allPosts = filtered;

    newPostsNotifier.updateNewPosts(_sentPosts, _receivedPosts);

    notifyListeners();
  }

  Future<void> load() async {
    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();

    try {
      _friend = (await relationRepo.getRelations())
          .takeWhile((item) => item.relation.status == RelationStatus.accepted)
          .toList();

      final results = await Future.wait([
        postRepo.getPostsSent(),
        postRepo.getPostReceived(),
      ]);

      // LỌC + GIỚI HẠN NGAY KHI LOAD BAN ĐẦU
      _sentPosts = _filterAndLimit(
        results[0] as List<PostSentItem>,
        (item) => item.post.createdAt,
      );
      _receivedPosts = _filterAndLimit(
        results[1] as List<PostReceivedItem>,
        (item) => item.post.createdAt,
      );

      _updateAllPosts();
    } catch (e) {
      debugPrint('Load posts error: $e');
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

// new_posts_notifier.dart
import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';

class NewPostsNotifier extends ChangeNotifier {
  DateTime? _lastActiveTime;
  int _newCount = 0;

  int get newCount => _newCount;

  void markActive() {
    _lastActiveTime = DateTime.now();
    _newCount = 0;
    notifyListeners();
  }

  void updateNewPosts(
    List<PostSentItem> sentPosts,
    List<PostReceivedItem> receivedPosts,
  ) {
    if (_lastActiveTime == null) return;

    final allPosts = <dynamic>[...sentPosts, ...receivedPosts];
    final newPosts = allPosts.where((item) {
      final createdAt = item.post.createdAt;
      return createdAt.isAfter(_lastActiveTime!);
    }).length;

    if (_newCount != newPosts) {
      _newCount = newPosts;
      notifyListeners();
    }
  }
}

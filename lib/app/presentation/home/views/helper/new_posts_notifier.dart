// new_posts_notifier.dart
import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/user.dart';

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
    List<({Post post, User user, List<Share> shares})> sentPosts,
    List<({Post post, User user, Share share})> receivedPosts,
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

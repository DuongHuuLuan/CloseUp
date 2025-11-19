// new_posts_notifier.dart
import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';

class NewPostsNotifier extends ChangeNotifier {
  DateTime? _lastActiveTime;
  int _newCount = 0;
  bool _isLoading = true; // Khởi tạo là true để hiển thị trạng thái tải ban đầu

  int get newCount => _newCount;
  bool get isLoading => _isLoading;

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
    if (_isLoading) {
      _isLoading = false;
      changed = true;
    }

    if (changed) {
      notifyListeners(); // Chỉ thông báo nếu _newCount hoặc _isLoading thay đổi
    }
  }
}

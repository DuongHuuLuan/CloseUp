import 'package:flutter/material.dart';
import 'package:locket_clone/features/home/entities/post.dart';
import 'package:locket_clone/features/home/repositories/post_repo.dart';

class PostViewModel extends ChangeNotifier {
  PostViewModel(this.repo) {
    repo.watchPosts().listen((event) {
      _posts = event;
      notifyListeners();
    });
  }

  final PostRepository repo;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Post> _posts = [];
  List<Post> get posts => _posts;

  /// Lấy dữ liệu ban đầu (lúc mở app)
  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    _posts = await repo.getPosts();

    _isLoading = false;
    notifyListeners();
  }

  void disposeVM() {
    repo.dispose();
    super.dispose();
  }
}

import 'package:flutter/material.dart';
import 'package:locket_clone/features/home/entities/closeup.dart';
import 'package:locket_clone/features/home/repositories/closeup_repo.dart';

class PostViewModel extends ChangeNotifier {
  PostViewModel(this.repo) {
    repo.watchCloseUps().listen((event) {
      _posts = event;
      notifyListeners();
    });
  }

  final CloseUpRepository repo;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<CloseUp> _posts = [];
  List<CloseUp> get posts => _posts;

  /// Lấy dữ liệu ban đầu (lúc mở app)
  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    _posts = await repo.getCloseUps();

    _isLoading = false;
    notifyListeners();
  }

  void disposeVM() {
    repo.dispose();
    super.dispose();
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:locket_clone/features/home/entities/closeup.dart';
import 'package:locket_clone/features/home/repositories/closeup_repo.dart';

class CloseUpViewModel extends ChangeNotifier {
  CloseUpViewModel(this.repo, {required this.userId}) {
    _subscription = repo.watchFeedOf(userId).listen((event) {
      _posts = event;
      notifyListeners();
    });
  }

  final CloseUpRepository repo;
  final String userId;

  StreamSubscription<List<CloseUp>>? _subscription;

  final bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<CloseUp> _posts = [];
  List<CloseUp> get posts => _posts;

  Future<void> load() async {
    // Trong repo hiện chưa có getCloseUps() nên có thể bỏ qua
    // hoặc thêm hàm đó nếu bạn cần load một lần thay vì stream.
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

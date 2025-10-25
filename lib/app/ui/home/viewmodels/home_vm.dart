import 'dart:async';

import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';

class HomeViewModel extends ChangeNotifier {
  final PostRepository repo;

  StreamSubscription<List<PostReceivedItem>>? _receivedSubscription;
  StreamSubscription<List<PostSentItem>>? _sentSubscription;

  List<PostReceivedItem> _receivedPosts = [];
  List<PostReceivedItem> get receivedPosts => _receivedPosts;

  List<PostSentItem> _sentPosts = [];
  List<PostSentItem> get sentPosts => _sentPosts;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  HomeViewModel(this.repo) {
    _sentSubscription = repo.watchPostsSent().listen((event) {
      _sentPosts = event;
      notifyListeners();
    });
    _receivedSubscription = repo.watchPostReceived().listen((event) {
      _receivedPosts = event;
      notifyListeners();
    });
  }

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    _sentPosts = await repo.getPostsSent();
    _receivedPosts = await repo.getPostReceived();

    _isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _receivedSubscription?.cancel();
    _sentSubscription?.cancel();
    super.dispose();
  }
}

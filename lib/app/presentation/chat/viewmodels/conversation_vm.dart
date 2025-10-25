import 'dart:async';

import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/conversation_repo.dart';

class ConversationViewModel extends ChangeNotifier {
  final ConversationRepository repo;

  StreamSubscription<List<ConversationItem>>? _conversationSubscription;

  List<ConversationItem> _chats = [];
  List<ConversationItem> get chats => _chats;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ConversationViewModel(this.repo) {
    _conversationSubscription = repo.watchConversations().listen((event) {
      _chats = event;
      notifyListeners();
    });
  }

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    _chats = await repo.getConversations();

    _isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _conversationSubscription?.cancel();
    super.dispose();
  }
}

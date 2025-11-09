import 'dart:async';

import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';

class ChatViewModel extends ChangeNotifier {
  final MessageRepository messageRepo;

  StreamSubscription<List<ConversationItem>>? _conversationSubscription;

  List<ConversationItem> _chats = [];
  List<ConversationItem> get chats => _chats;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ChatViewModel(this.messageRepo) {
    _conversationSubscription = messageRepo.watchConversations().listen((
      event,
    ) {
      _chats = event;
      notifyListeners();
    });
  }

  Future<void> refresh() async {
    _isLoading = true;
    notifyListeners();

    _isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _conversationSubscription?.cancel();
    super.dispose();
  }
}

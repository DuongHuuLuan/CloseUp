import 'dart:async';

import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/domain/repositories/friend_repo.dart';

class MessageViewModel extends ChangeNotifier {
  final FriendRepository friendRepo;
  final MessageRepository messageRepo;

  final String partnerId;

  StreamSubscription<FriendItem?>? _friendSubscription;
  StreamSubscription<List<MessageItem>>? _messageSubscription;

  FriendItem? _friend;
  FriendItem? get friend => _friend;

  List<MessageItem> _messages = [];
  List<MessageItem> get messages => _messages;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  MessageViewModel(this.friendRepo, this.messageRepo, this.partnerId) {
    _friendSubscription = friendRepo.watchFriendByUser(partnerId).listen((
      event,
    ) {
      _friend = event;
      notifyListeners();
    });
    _messageSubscription = messageRepo.watchMessages(partnerId).listen((event) {
      _messages = event;
      notifyListeners();
    });
  }

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    _friend = await friendRepo.getFriendByUser(partnerId);
    _messages = await messageRepo.getMessages(partnerId);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    await messageRepo.sendMessage(partnerId, text.trim());
    await load();
  }

  @override
  void dispose() {
    _friendSubscription?.cancel();
    _messageSubscription?.cancel();
    super.dispose();
  }
}

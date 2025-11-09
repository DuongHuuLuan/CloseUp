import 'dart:async';

import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';

class ConversationViewModel extends ChangeNotifier {
  final RelationRepository friendRepo;
  final MessageRepository messageRepo;

  final String partnerId;

  StreamSubscription<RelationItem?>? _friendSubscription;
  StreamSubscription<List<MessageItem>>? _messageSubscription;

  RelationItem? _friend;
  RelationItem? get friend => _friend;

  List<MessageItem> _messages = [];
  List<MessageItem> get messages => _messages;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ConversationViewModel(this.friendRepo, this.messageRepo, this.partnerId) {
    _friendSubscription = friendRepo.watchRelationByUser(partnerId).listen((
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

    _friend = await friendRepo.getRelationByUser(partnerId);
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

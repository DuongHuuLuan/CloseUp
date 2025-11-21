import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';

class ConversationViewModel extends ChangeNotifier {
  final ProfileRepository profileRepo;
  final MessageRepository messageRepo;

  final String partnerId;

  StreamSubscription<Profile?>? _profileSubscription;
  StreamSubscription<List<MessageItem>>? _messageSubscription;

  Profile? _partner;
  Profile? get partner => _partner;

  List<MessageItem> _messages = [];
  List<MessageItem> get messages => _messages;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ConversationViewModel(this.profileRepo, this.messageRepo, this.partnerId) {
    _profileSubscription = profileRepo.watchProfile(partnerId).listen((data) {
      if (_partner == null) _messages = [];
      _partner = data;
      notifyListeners();
    });
    _messageSubscription = messageRepo.watchMessages(partnerId).listen((data) {
      messageRepo.seenMessages(data);
      _messages = data;
      notifyListeners();
    });
  }

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    _partner = await profileRepo.watchProfile(partnerId).first;
    _messages = await messageRepo.watchMessages(partnerId).first;

    _isLoading = false;
    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    await messageRepo.sendMessage(partnerId, text.trim());
    await load();
  }

  Future<void> sendEmoji(Message message, String? emoji) async {
    await messageRepo.sendEmoji(message, emoji);
  }

  Future<void> recallMessage(Message message) async {
    await messageRepo.recallMessage(message);
  }

  @override
  void dispose() {
    _profileSubscription?.cancel();
    _messageSubscription?.cancel();
    super.dispose();
  }
}

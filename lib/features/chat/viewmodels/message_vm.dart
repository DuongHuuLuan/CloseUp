import 'package:flutter/material.dart';
import 'package:locket_clone/features/chat/entities/message.dart';
import 'package:locket_clone/features/chat/repositories/message_repo.dart';
import 'package:locket_clone/features/friends/models/friend.dart';
import 'package:locket_clone/features/friends/repositories/friend_repo.dart';

class MessageViewModel extends ChangeNotifier {
  MessageViewModel(this.friendRepo, this.messageRepo, this.partnerId) {
    friendRepo.watchFriendByUser(partnerId).listen((event) {
      _friend = event;
      notifyListeners();
    });
    messageRepo.watchMessages(partnerId).listen((event) {
      _messages = event;
      notifyListeners();
    });
  }

  final FriendRepository friendRepo;
  final MessageRepository messageRepo;
  final String partnerId;

  Friend? _friend;
  Friend? get friend => _friend;
  List<Message> _messages = [];
  List<Message> get messages => _messages;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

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
}

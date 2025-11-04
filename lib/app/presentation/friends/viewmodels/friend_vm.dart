import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/friend.dart';
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/domain/repositories/friend_repo.dart';

typedef FriendItem = ({Friend friend, User user});

class FriendViewModel extends ChangeNotifier {
  final FriendRepository _friendRepo;

  FriendViewModel(this._friendRepo) {
    _loadFriends();
  }

  List<FriendItem> _friends = [];
  List<FriendItem> get friends => _friends;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  Future<void> _loadFriends() async {
    _isLoading = true;
    notifyListeners();

    try {
      final stream = _friendRepo.watchFriends();
      stream.listen((friendItems) {
        _friends = friendItems;
        _isLoading = false;
        notifyListeners();
      });
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Tải lại (kéo xuống refresh)
  Future<void> refresh() => _loadFriends();
}

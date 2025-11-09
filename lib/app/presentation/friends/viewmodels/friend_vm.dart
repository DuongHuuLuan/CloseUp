import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';

class FriendViewModel extends ChangeNotifier {
  final RelationRepository _friendRepo;

  FriendViewModel(this._friendRepo) {
    _loadFriends();
  }

  List<RelationItem> _relations = [];
  List<RelationItem> get relations => _relations;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  Future<void> _loadFriends() async {
    _isLoading = true;
    notifyListeners();

    try {
      final stream = _friendRepo.watchRelations();
      stream.listen((friendItems) {
        _relations = friendItems;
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

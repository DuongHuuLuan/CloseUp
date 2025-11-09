import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';

class FriendViewModel extends ChangeNotifier {
  final ProfileRepository profileRepo;
  final RelationRepository relationRepo;

  StreamSubscription<List<RelationItem>>? _relationSubscription;

  Map<String, RelationItem> _friends = {};
  Map<String, RelationItem> get friends => _friends;

  Map<String, RelationItem> _receivedRequests = {};
  Map<String, RelationItem> get receivedRequests => _receivedRequests;

  Map<String, RelationItem> _sentRequests = {};
  Map<String, RelationItem> get sentRequests => _sentRequests;

  Profile? _searchResult;
  Profile? get searchResult => _searchResult;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _onDataChanged(List<RelationItem> items) {
    final Map<String, RelationItem> friends = {};
    final Map<String, RelationItem> receivedRequests = {};
    final Map<String, RelationItem> sentRequests = {};

    for (var item in items) {
      final status = item.relation.status;
      final aUserId = item.relation.aUserId;
      final bUserId = item.relation.bUserId;
      final partnerId = item.profile.id;

      if (status == RelationStatus.accepted) {
        friends[partnerId] = item;
        continue;
      }

      if ((status == RelationStatus.aRequest && aUserId == partnerId) ||
          (status == RelationStatus.bRequest && bUserId == partnerId)) {
        receivedRequests[partnerId] = item;
        continue;
      }

      if ((status == RelationStatus.aRequest && bUserId == partnerId) ||
          (status == RelationStatus.bRequest && aUserId == partnerId)) {
        sentRequests[partnerId] = item;
        continue;
      }
    }

    _friends = friends;
    _receivedRequests = receivedRequests;
    _sentRequests = sentRequests;
  }

  FriendViewModel(this.profileRepo, this.relationRepo) {
    _relationSubscription = relationRepo.watchRelations().listen((items) {
      logd('FriendViewModel', 'Updated ${items.length} items');
      _onDataChanged(items);
      notifyListeners();
    });
  }

  Future<void> searchFriend(String query) async {
    if (query.isEmpty) return;
    _isLoading = true;
    notifyListeners();

    _searchResult = await profileRepo.searchProfiles(query);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> refresh() async {
    _isLoading = true;
    notifyListeners();

    await relationRepo.getRelations().then(
      (friendItems) => _onDataChanged(friendItems),
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addFriend(String partnerId) async {
    await relationRepo.sendFriendRequest(partnerId);
  }

  Future<void> respondToRequest(String partnerId, bool accept) async {
    final relation = _receivedRequests[partnerId]?.relation;
    if (relation == null) return;
    await relationRepo.respondToRequest(relation, accept);
  }

  Future<void> removeFriend(String partnerId) async {
    final relationId = _friends[partnerId]?.relation.id;
    if (relationId == null) return;
    await relationRepo.removeFriend(relationId);
  }

  Future<void> cancelRequest(String partnerId) async {
    final relationId = _sentRequests[partnerId]?.relation.id;
    if (relationId == null) return;
    await relationRepo.cancelRequest(relationId);
  }

  @override
  void dispose() {
    _relationSubscription?.cancel();
    super.dispose();
  }
}

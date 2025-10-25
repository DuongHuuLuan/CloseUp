import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/services/mappers.dart';
import 'package:locket_clone/app/data/sources/local/services/friend_service.dart';
import 'package:locket_clone/app/domain/models/friend.dart';
import 'package:locket_clone/app/domain/repositories/friend_repo.dart';

class FriendRepoImpl implements FriendRepository {
  final DriftFriendService _localService;
  final String _currentUserId;

  FriendRepoImpl(DriftBase drift, this._currentUserId)
    : _localService = DriftFriendService(drift);

  @override
  Stream<List<FriendItem>> watchFriends() {
    final friendStatus = FriendStatus.accepted;
    return _localService
        .watchFriendsOf(_currentUserId, friendStatus.index)
        .map(
          (rows) => rows
              .map(
                (r) => (friend: r.friend.toDomain(), user: r.user.toDomain()),
              )
              .toList(),
        );
  }

  @override
  Future<List<FriendItem>> getFriends() {
    return watchFriends().first;
  }

  @override
  Stream<FriendItem?> watchFriendByUser(String partnerId) {
    final friendStatus = FriendStatus.accepted;
    return _localService
        .watchFriendByUser(_currentUserId, partnerId, friendStatus.index)
        .map(
          (data) => data == null
              ? null
              : (friend: data.friend.toDomain(), user: data.user.toDomain()),
        );
  }

  @override
  Future<FriendItem?> getFriendByUser(String partnerId) {
    return watchFriendByUser(partnerId).first;
  }

  @override
  Future<bool> addFriend(String friendId) {
    return Future.value(false);
  }

  @override
  Future<bool> removeFriend(String friendId) {
    return Future.value(false);
  }
}

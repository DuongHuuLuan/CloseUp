import 'package:locket_clone/core/database/daos.dart';
import 'package:locket_clone/features/auth/entities/user.dart';
import 'package:locket_clone/features/friends/models/friend.dart';
import 'package:locket_clone/features/friends/repositories/friend_repo.dart';

class FriendRepoImpl implements FriendRepository {
  FriendRepoImpl({required this.dao, required this.currentUserId});

  final FriendsDao dao;
  final String currentUserId;

  @override
  Stream<List<Friend>> watchFriends() {
    final friendStatus = FriendStatus.accepted;
    return dao.watchFriendsOf(currentUserId, friendStatus.index).map((
      dataList,
    ) {
      return dataList.map((data) {
        return Friend(
          user: User(
            userId: data.id,
            username: data.username,
            firstName: data.firstName,
            lastName: data.lastName,
            avatarUrl: data.avatarUrl,
          ),
          status: friendStatus,
        );
      }).toList();
    });
  }

  @override
  Future<List<Friend>> getFriends() {
    final friendStatus = FriendStatus.accepted;
    return dao.getFriendsOf(currentUserId, friendStatus.index).then((dataList) {
      return dataList.map((data) {
        return Friend(
          user: User(
            userId: data.id,
            username: data.username,
            firstName: data.firstName,
            lastName: data.lastName,
            avatarUrl: data.avatarUrl,
          ),
          status: friendStatus,
        );
      }).toList();
    });
  }

  @override
  Stream<Friend?> watchFriendByUser(String partnerId) {
    final friendStatus = FriendStatus.accepted;
    return dao
        .watchFriendByUser(currentUserId, partnerId, friendStatus.index)
        .map((data) {
          if (data == null) return null;
          return Friend(
            user: User(
              userId: data.id,
              username: data.username,
              firstName: data.firstName,
              lastName: data.lastName,
              avatarUrl: data.avatarUrl,
            ),
            status: friendStatus,
          );
        });
  }

  @override
  Future<Friend?> getFriendByUser(String partnerId) {
    final friendStatus = FriendStatus.accepted;
    return dao
        .getFriendByUser(currentUserId, partnerId, friendStatus.index)
        .then((data) {
          if (data == null) return null;
          return Friend(
            user: User(
              userId: data.id,
              username: data.username,
              firstName: data.firstName,
              lastName: data.lastName,
              avatarUrl: data.avatarUrl,
            ),
            status: friendStatus,
          );
        });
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

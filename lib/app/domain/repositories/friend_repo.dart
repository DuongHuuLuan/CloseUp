import 'package:locket_clone/app/domain/models/friend.dart';
import 'package:locket_clone/app/domain/models/user.dart';

typedef FriendItem = ({Friend friend, User user});

abstract class FriendRepository {
  Stream<List<FriendItem>> watchFriends();
  Future<List<FriendItem>> getFriends();
  Stream<FriendItem?> watchFriendByUser(String partnerId);
  Future<FriendItem?> getFriendByUser(String partnerId);
  Future<bool> addFriend(String friendId);
  Future<bool> removeFriend(String friendId);
}

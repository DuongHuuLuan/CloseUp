import 'package:locket_clone/app/domain/models/friend.dart';

abstract class FriendRepository {
  Stream<List<Friend>> watchFriends();
  Future<List<Friend>> getFriends();
  Stream<Friend?> watchFriendByUser(String partnerId);
  Future<Friend?> getFriendByUser(String partnerId);
  Future<bool> addFriend(String friendId);
  Future<bool> removeFriend(String friendId);
}

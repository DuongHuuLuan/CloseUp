abstract class FriendRepository {
  Future<List<String>> getFriends();
  Future<bool> addFriend(String friendId);
  Future<bool> removeFriend(String friendId);
}
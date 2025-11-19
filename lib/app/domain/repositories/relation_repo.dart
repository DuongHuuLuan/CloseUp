import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/models/profile.dart';

typedef RelationItem = ({Relation relation, Profile profile});

abstract class RelationRepository {
  Stream<List<RelationItem>> watchRelations();
  Future<List<RelationItem>> getRelations();
  Future<void> sendFriendRequest(String partnerId);
  Future<void> respondToRequest(Relation relation, bool accept);
  Future<void> removeFriend(String relationId);
  Future<void> blockFriend(Relation relation);
  Future<void> blockUser(String partnerId);
  Future<void> unblockUser(String relationId);
  Future<void> cancelRequest(String relationId);
}

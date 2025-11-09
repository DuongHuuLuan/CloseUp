import 'package:locket_clone/app/data/sources/remote/pocket/base/service.dart';
import 'package:pocketbase/pocketbase.dart';

class PocketRelationService extends PocketService {
  PocketRelationService(super.pb);

  // Future<List<({RecordModel relation, RecordModel profile})>?> getFriends(
  //   String userId,
  // ) async {
  //   return getFriendsOrRequests(userId, friends);
  // }

  // Future<List<({RecordModel relation, RecordModel profile})>?> getRequests(
  //   String userId,
  // ) async {
  //   return getFriendsOrRequests(userId, requests);
  // }

  // Future<List<({RecordModel relation, RecordModel profile})>?>
  // getFriendsOrRequests(String userId, String collection) async {
  //   try {
  //     final result = await pb
  //         .collection(collection)
  //         .getFullList(filter: 'aUserId="$userId"||bUserId="$userId"');

  //     return result.map((record) {
  //       final aUserId = record.data['aUserId'];

  //       RecordModel relation = RecordModel();
  //       RecordModel profile = RecordModel();

  //       relation.set('id', record.data['id']);
  //       relation.set('aUserId', record.data['aUserId']);
  //       relation.set('bUserId', record.data['bUserId']);
  //       relation.set('status', record.data['status']);
  //       relation.set('created', record.data['created']);
  //       relation.set('updated', record.data['updated']);

  //       Map<String, String> keys = {
  //         'userId': aUserId == userId ? 'userIdB' : 'userIdA',
  //         'username': aUserId == userId ? 'usernameB' : 'usernameA',
  //         'firstName': aUserId == userId ? 'firstNameB' : 'firstNameA',
  //         'lastName': aUserId == userId ? 'lastNameB' : 'lastNameA',
  //         'avatar': aUserId == userId ? 'avatarB' : 'avatarA',
  //         'visible': aUserId == userId ? 'visibleB' : 'visibleA',
  //         'created': aUserId == userId ? 'createdB' : 'createdA',
  //         'updated': aUserId == userId ? 'updatedB' : 'updatedA',
  //       };

  //       keys.forEach((modelKey, recordKey) {
  //         profile.set(modelKey, record.data[recordKey]);
  //       });

  //       final avatarUrl = getPocketbaseImageUrl(pb, profile, keys['avatar']!);
  //       profile.set('avatarUrl', avatarUrl.isNotEmpty ? avatarUrl : null);

  //       return (relation: relation, profile: profile);
  //     }).toList();
  //   } catch (_) {}
  //   return null;
  // }

  // Future<List<({RecordModel relation, RecordModel profile})>?> getBlocks(
  //   String userId,
  // ) async {
  //   try {
  //     final result = await pb
  //         .collection(blocks)
  //         .getFullList(filter: 'aUserId="$userId"||bUserId="$userId"');

  //     return result.map((record) {
  //       RecordModel relation = RecordModel();
  //       RecordModel profile = RecordModel();

  //       relation.set('id', record.data['id']);
  //       relation.set('aUserId', record.data['aUserId']);
  //       relation.set('bUserId', record.data['bUserId']);
  //       relation.set('status', record.data['status']);
  //       relation.set('created', record.data['created']);
  //       relation.set('updated', record.data['updated']);

  //       Map<String, String> keys = {
  //         'userId': 'userIdX',
  //         'username': 'usernameX',
  //         'firstName': 'firstNameX',
  //         'lastName': 'lastNameX',
  //         'avatar': 'avatarX',
  //         'visible': 'visibleX',
  //         'created': 'createdX',
  //         'updated': 'updatedX',
  //       };

  //       keys.forEach((modelKey, recordKey) {
  //         profile.set(modelKey, record.data[recordKey]);
  //       });

  //       final avatarUrl = getPocketbaseImageUrl(pb, profile, keys['avatar']!);
  //       profile.set('avatarUrl', avatarUrl.isNotEmpty ? avatarUrl : null);

  //       return (relation: relation, profile: profile);
  //     }).toList();
  //   } catch (_) {}
  //   return null;
  // }

  Future<List<RecordModel>?> getRelations(String userId) async {
    try {
      final result = await pb.collection(relations).getFullList();
      return result;
    } catch (_) {}
    return null;
  }

  Future<RecordModel?> createRelation(Map<String, dynamic> body) async {
    try {
      return await pb.collection(relations).create(body: body);
    } catch (_) {}
    return null;
  }

  Future<void> updateRelation(
    String relationId,
    Map<String, dynamic> body,
  ) async {
    try {
      await pb.collection(relations).update(relationId, body: body);
    } catch (_) {}
  }

  Future<void> deleteRelation(String relationId) async {
    try {
      await pb.collection(relations).delete(relationId);
    } catch (_) {}
  }
}

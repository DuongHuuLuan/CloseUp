import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';

class LocalFriendService {
  final DriftBase db;
  final $FriendsTable friends;
  final $UsersTable users;

  LocalFriendService(this.db) : friends = db.friends, users = db.users;

  Future<void> upsertFriend(FriendsCompanion f) async {
    await db.into(friends).insert(f, mode: InsertMode.insertOrReplace);
  }

  Future<int> removeById(String id) =>
      (db.delete(friends)..where((t) => t.id.equals(id))).go();

  Stream<List<({FriendData friend, UserData user})>> watchFriendsOf(
    String currentUserId,
    int friendStatus,
  ) {
    final q =
        (db.select(friends)..where(
              (f) =>
                  (f.aUserId.equals(currentUserId) |
                      f.bUserId.equals(currentUserId)) &
                  f.status.equals(friendStatus),
            ))
            .join([
              innerJoin(
                users,
                (users.id.equalsExp(friends.aUserId) |
                        users.id.equalsExp(friends.bUserId)) &
                    users.id.equals(currentUserId).not(),
              ),
            ])
          ..orderBy([OrderingTerm.asc(friends.createdAt)]);

    return q.watch().map((rows) {
      return rows.map((r) {
        final friend = r.readTable(friends);
        final user = r.readTable(users);
        return (friend: friend, user: user);
      }).toList();
    });
  }

  Stream<({FriendData friend, UserData user})?> watchFriendByUser(
    String currentUserId,
    String partnerId,
    int friendStatus,
  ) {
    final q =
        (db.select(friends)..where(
              (f) =>
                  (((f.aUserId.equals(currentUserId) &
                          f.bUserId.equals(partnerId)) |
                      (f.bUserId.equals(currentUserId) &
                          f.aUserId.equals(partnerId)))) &
                  f.status.equals(friendStatus),
            ))
            .join([
              innerJoin(
                users,
                (users.id.equalsExp(friends.aUserId) |
                        users.id.equalsExp(friends.bUserId)) &
                    users.id.equals(currentUserId).not(),
              ),
            ])
          ..orderBy([OrderingTerm.asc(friends.createdAt)]);

    return q.watchSingleOrNull().map((data) {
      if (data == null) return null;
      final friend = data.readTable(friends);
      final user = data.readTable(users);
      return (friend: friend, user: user);
    });
  }
}

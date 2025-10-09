import 'package:drift/drift.dart';
import 'package:locket_clone/features/chat/entities/message.dart';
import 'app_database.dart';
import 'tables.dart';

part 'daos.g.dart';

@DriftAccessor(tables: [Users])
class UsersDao extends DatabaseAccessor<AppDatabase> with _$UsersDaoMixin {
  UsersDao(super.db);

  Future<void> upsertUser(UsersCompanion u) async {
    await into(users).insert(u, mode: InsertMode.insertOrReplace);
  }

  Future<UserData?> findById(String id) =>
      (select(users)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<UserData?> findByUsername(String username) => (select(
    users,
  )..where((t) => t.username.equals(username))).getSingleOrNull();

  Future<int> deleteById(String id) =>
      (delete(users)..where((t) => t.id.equals(id))).go();

  Stream<List<UserData>> watchAll() =>
      (select(users)..orderBy([(t) => OrderingTerm.asc(t.username)])).watch();
}

@DriftAccessor(tables: [Friends, Users])
class FriendsDao extends DatabaseAccessor<AppDatabase> with _$FriendsDaoMixin {
  FriendsDao(super.db);

  Future<void> upsertFriend(FriendsCompanion f) async {
    await into(friends).insert(f, mode: InsertMode.insertOrReplace);
  }

  Future<int> removeById(String id) =>
      (delete(friends)..where((t) => t.id.equals(id))).go();

  Stream<List<UserData>> watchFriendsOf(
    String currentUserId,
    int friendStatus,
  ) {
    final q =
        (select(friends)..where(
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
        final f = r.readTable(friends);
        final u = r.readTable(users);
        if (u.id == currentUserId) {
          final otherId = f.aUserId == currentUserId ? f.bUserId : f.aUserId;
          return UserData(
            id: otherId,
            username: '',
            firstName: '',
            lastName: '',
            avatarUrl: null,
            createdAt: DateTime.now(),
            updatedAt: null,
          );
        } else {
          return u;
        }
      }).toList();
    });
  }

  Future<List<UserData>> getFriendsOf(String currentUserId, int friendStatus) {
    final q =
        (select(friends)..where(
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

    return q.get().then((rows) {
      return rows.map((r) {
        final f = r.readTable(friends);
        final u = r.readTable(users);
        if (u.id == currentUserId) {
          final otherId = f.aUserId == currentUserId ? f.bUserId : f.aUserId;
          return UserData(
            id: otherId,
            username: u.username,
            firstName: u.firstName,
            lastName: u.lastName,
            avatarUrl: u.avatarUrl,
            createdAt: u.createdAt,
            updatedAt: u.updatedAt,
          );
        } else {
          return u;
        }
      }).toList();
    });
  }

  Stream<UserData?> watchFriendByUser(
    String currentUserId,
    String partnerId,
    int friendStatus,
  ) {
    final q =
        (select(friends)..where(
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
      final userData = data.readTable(users);
      return UserData(
        id: userData.id,
        username: userData.username,
        firstName: userData.firstName,
        lastName: userData.lastName,
        avatarUrl: userData.avatarUrl,
        createdAt: userData.createdAt,
        updatedAt: userData.updatedAt,
      );
    });
  }

  Future<UserData?> getFriendByUser(
    String currentUserId,
    String partnerId,
    int friendStatus,
  ) {
    final q =
        (select(friends)..where(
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

    return q.get().then((data) {
      if (data.isEmpty) return null;
      final userData = data.first.readTable(users);
      return UserData(
        id: userData.id,
        username: userData.username,
        firstName: userData.firstName,
        lastName: userData.lastName,
        avatarUrl: userData.avatarUrl,
        createdAt: userData.createdAt,
        updatedAt: userData.updatedAt,
      );
    });
  }
}

@DriftAccessor(tables: [Closeups, Users])
class CloseupsDao extends DatabaseAccessor<AppDatabase>
    with _$CloseupsDaoMixin {
  CloseupsDao(super.db);

  Future<void> upsert(CloseupsCompanion c) =>
      into(closeups).insert(c, mode: InsertMode.insertOrReplace);

  Stream<List<(CloseupData, UserData)>> watchFeedOf(String userId) {
    final q = select(closeups).join([
      innerJoin(users, users.id.equalsExp(closeups.posterId)),
    ])..orderBy([OrderingTerm.desc(closeups.createdAt)]);
    return q.watch().map(
      (rows) =>
          rows.map((r) => (r.readTable(closeups), r.readTable(users))).toList(),
    );
  }
}

@DriftAccessor(tables: [Shares, Closeups, Users])
class SharesDao extends DatabaseAccessor<AppDatabase> with _$SharesDaoMixin {
  SharesDao(super.db);

  Future<void> upsert(SharesCompanion s) =>
      into(shares).insert(s, mode: InsertMode.insertOrReplace);

  Stream<List<(ShareData, CloseupData)>> watchSharesReceived(
    String currentUserId,
  ) {
    final q =
        select(
            shares,
          ).join([innerJoin(closeups, closeups.id.equalsExp(shares.closeupId))])
          ..where(shares.receiverId.equals(currentUserId))
          ..orderBy([OrderingTerm.desc(shares.createdAt)]);
    return q.watch().map(
      (rows) => rows
          .map((r) => (r.readTable(shares), r.readTable(closeups)))
          .toList(),
    );
  }
}

@DriftAccessor(tables: [Users, Friends, Messages])
class ConversationsDao extends DatabaseAccessor<AppDatabase>
    with _$ConversationsDaoMixin {
  ConversationsDao(super.db);

  Stream<List<({UserData user, MessageData? message})>>
  watchFriendConversations(String currentUserId, int friendStatus) {
    final query = customSelect(
      '''
    WITH my_friends AS (
      SELECT f.id AS friend_id,
             CASE WHEN f.a_user_id = ? THEN f.b_user_id ELSE f.a_user_id END AS partner_id
      FROM friends f
      WHERE (f.a_user_id = ? OR f.b_user_id = ?) AND f.status = ?
    ),
    ranked_msgs AS (
      SELECT
        CASE WHEN m.sender_id = ? THEN m.receiver_id ELSE m.sender_id END AS partner_id,
        m.id, m.sender_id, m.receiver_id, m.content, m.status,
        m.created_at, m.updated_at,
        ROW_NUMBER() OVER (
          PARTITION BY CASE WHEN m.sender_id = ? THEN m.receiver_id ELSE m.sender_id END
          ORDER BY m.created_at DESC, m.id DESC
        ) AS rn
      FROM messages m
      WHERE m.sender_id = ? OR m.receiver_id = ?
    )
    SELECT
      mf.friend_id,
      u.id AS partner_id, u.username AS partner_username, u.first_name AS partner_first_name, u.last_name AS partner_last_name, u.avatar_url AS partner_avatar_url,
      rm.id AS message_id, rm.sender_id AS message_sender_id, rm.receiver_id AS message_receiver_id, rm.content AS message_content, rm.status AS message_status,
      rm.created_at AS message_created_at, rm.updated_at AS message_updated_at
    FROM my_friends mf
    JOIN users u ON u.id = mf.partner_id
    LEFT JOIN ranked_msgs rm ON rm.partner_id = mf.partner_id AND rm.rn = 1
    ORDER BY (rm.created_at IS NULL), rm.created_at DESC, rm.id DESC
    ''',
      variables: [
        Variable(currentUserId),
        Variable(currentUserId),
        Variable(currentUserId),
        Variable(friendStatus),
        Variable(currentUserId),
        Variable(currentUserId),
        Variable(currentUserId),
        Variable(currentUserId),
      ],
      readsFrom: {friends, users, messages},
    );

    return query.watch().map((rows) {
      return rows.map((row) {
        final user = UserData(
          id: row.read<String>('partner_id'),
          username: row.read<String>('partner_username'),
          firstName: row.read<String>('partner_first_name'),
          lastName: row.read<String>('partner_last_name'),
          avatarUrl: row.readNullable<String>('partner_avatar_url'),
          createdAt: DateTime.fromMillisecondsSinceEpoch(0).toLocal(),
          updatedAt: DateTime.fromMillisecondsSinceEpoch(0).toLocal(),
        );

        MessageData? message;
        final messageId = row.readNullable<String>('message_id');
        if (messageId != null) {
          message = MessageData(
            id: messageId,
            senderId: row.read<String>('message_sender_id'),
            receiverId: row.read<String>('message_receiver_id'),
            content: row.read<String>('message_content'),
            replyId: row.readNullable<String>('message_reply_id'),
            emoji: row.readNullable<String>('message_emoji'),
            status: MessageStatus.values[row.read<int>('message_status')],
            createdAt: DateTime.fromMillisecondsSinceEpoch(
              row.read<int>('message_created_at'),
            ).toLocal(),
            updatedAt: row.readNullable<int>('message_updated_at') != null
                ? DateTime.fromMillisecondsSinceEpoch(
                    row.read<int>('message_updated_at'),
                  ).toLocal()
                : null,
          );
        }

        return (user: user, message: message);
      }).toList();
    });
  }

  Future<List<({UserData user, MessageData? message})>> getFriendConversations(
    String currentUserId,
    int friendStatus,
  ) {
    final query = customSelect(
      '''
    WITH my_friends AS (
      SELECT f.id AS friend_id,
             CASE WHEN f.a_user_id = ? THEN f.b_user_id ELSE f.a_user_id END AS partner_id
      FROM friends f
      WHERE (f.a_user_id = ? OR f.b_user_id = ?) AND f.status = ?
    ),
    ranked_msgs AS (
      SELECT
        CASE WHEN m.sender_id = ? THEN m.receiver_id ELSE m.sender_id END AS partner_id,
        m.id, m.sender_id, m.receiver_id, m.content, m.status,
        m.created_at, m.updated_at,
        ROW_NUMBER() OVER (
          PARTITION BY CASE WHEN m.sender_id = ? THEN m.receiver_id ELSE m.sender_id END
          ORDER BY m.created_at DESC, m.id DESC
        ) AS rn
      FROM messages m
      WHERE m.sender_id = ? OR m.receiver_id = ?
    )
    SELECT
      mf.friend_id,
      u.id AS partner_id, u.username AS partner_username, u.first_name AS partner_first_name, u.last_name AS partner_last_name, u.avatar_url AS partner_avatar_url,
      rm.id AS message_id, rm.sender_id AS message_sender_id, rm.receiver_id AS message_receiver_id, rm.content AS message_content, rm.status AS message_status,
      rm.created_at AS message_created_at, rm.updated_at AS message_updated_at
    FROM my_friends mf
    JOIN users u ON u.id = mf.partner_id
    LEFT JOIN ranked_msgs rm ON rm.partner_id = mf.partner_id AND rm.rn = 1
    ORDER BY (rm.created_at IS NULL), rm.created_at DESC, rm.id DESC
    ''',
      variables: [
        Variable(currentUserId),
        Variable(currentUserId),
        Variable(currentUserId),
        Variable(friendStatus),
        Variable(currentUserId),
        Variable(currentUserId),
        Variable(currentUserId),
        Variable(currentUserId),
      ],
      readsFrom: {friends, users, messages},
    );

    return query.get().then((rows) {
      return rows.map((row) {
        final user = UserData(
          id: row.read<String>('partner_id'),
          username: row.read<String>('partner_username'),
          firstName: row.read<String>('partner_first_name'),
          lastName: row.read<String>('partner_last_name'),
          avatarUrl: row.readNullable<String>('partner_avatar_url'),
          createdAt: DateTime.fromMillisecondsSinceEpoch(0).toLocal(),
          updatedAt: DateTime.fromMillisecondsSinceEpoch(0).toLocal(),
        );

        MessageData? message;
        final messageId = row.readNullable<String>('message_id');
        if (messageId != null) {
          message = MessageData(
            id: messageId,
            senderId: row.read<String>('message_sender_id'),
            receiverId: row.read<String>('message_receiver_id'),
            content: row.read<String>('message_content'),
            replyId: row.readNullable<String>('message_reply_id'),
            emoji: row.readNullable<String>('message_emoji'),
            status: MessageStatus.values[row.read<int>('message_status')],
            createdAt: DateTime.fromMillisecondsSinceEpoch(
              row.read<int>('message_created_at'),
            ).toLocal(),
            updatedAt: row.readNullable<int>('message_updated_at') != null
                ? DateTime.fromMillisecondsSinceEpoch(
                    row.read<int>('message_updated_at'),
                  ).toLocal()
                : null,
          );
        }

        return (user: user, message: message);
      }).toList();
    });
  }
}

@DriftAccessor(tables: [Messages])
class MessagesDao extends DatabaseAccessor<AppDatabase>
    with _$MessagesDaoMixin {
  MessagesDao(super.db);

  Stream<List<Message>> watchMessages(String aUser, String bUser) {
    final q = select(messages)
      ..where(
        (t) =>
            (t.senderId.equals(aUser) & t.receiverId.equals(bUser)) |
            (t.senderId.equals(bUser) & t.receiverId.equals(aUser)),
      )
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);

    return (q
        .map(
          (row) => Message(
            messageId: row.id,
            content: row.content,
            role: row.senderId == aUser ? MessageRole.me : MessageRole.partner,
            timestamp: row.createdAt,
            status: row.status,
            messageReplyCloseup: null,
            emoji: row.emoji,
          ),
        )
        .watch());
  }

  Future<List<Message>> getMessages(String aUser, String bUser) {
    final q =
        (select(messages)
              ..where(
                (t) =>
                    (t.senderId.equals(aUser) & t.receiverId.equals(bUser)) |
                    (t.senderId.equals(bUser) & t.receiverId.equals(aUser)),
              )
              ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
            .join([
              leftOuterJoin(shares, shares.id.equalsExp(messages.replyId)),
              leftOuterJoin(closeups, closeups.id.equalsExp(shares.closeupId)),
            ]);
    return (q.map((row) {
      final msg = row.readTable(messages);
      final share = row.readTableOrNull(shares);
      final closeup = row.readTableOrNull(closeups);
      return Message(
        messageId: msg.id,
        content: msg.content,
        role: msg.senderId == aUser ? MessageRole.me : MessageRole.partner,
        timestamp: msg.createdAt,
        status: msg.status,
        emoji: msg.emoji,
        messageReplyCloseup: share != null && closeup != null
            ? MessageReplyCloseup(
                shareId: share.id,
                imageUrl: closeup.imageUrl,
                timestamp: closeup.createdAt,
              )
            : null,
      );
    }).get());
  }

  Future<void> insertMessage(MessagesCompanion data) async {
    await into(messages).insert(data);
  }

  Future<int> setEmoji({
    required String messageId,
    required String emoji,
    required DateTime updatedAt,
  }) {
    return (update(messages)..where((t) => t.id.equals(messageId))).write(
      MessagesCompanion(emoji: Value(emoji), updatedAt: Value(updatedAt)),
    );
  }

  Future<int> deleteById(String id) {
    return (delete(messages)..where((t) => t.id.equals(id))).go();
  }
}

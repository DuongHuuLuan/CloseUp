import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/service.dart';

class DriftMessageService extends DriftService {
  DriftMessageService(super.db);

  Stream<List<({MessageData message, PostData? post})>> watchMessages(
    String aUser,
    String bUser,
  ) {
    try {
      final q =
          (db.select(messages)
                ..where(
                  (t) =>
                      ((t.senderId.equals(aUser) & t.receiverId.equals(bUser)) |
                          (t.senderId.equals(bUser) &
                              t.receiverId.equals(aUser))) &
                      t.available.equals(true),
                )
                ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
              .join([
                leftOuterJoin(
                  shares,
                  (shares.receiverId.equals(aUser) |
                          shares.receiverId.equals(bUser)) &
                      shares.id.equalsExp(messages.shareId),
                ),
                leftOuterJoin(
                  posts,
                  (posts.posterId.equals(aUser) |
                          posts.posterId.equals(bUser)) &
                      posts.id.equalsExp(shares.postId),
                ),
              ]);
      return (q.map((row) {
        final message = row.readTable(messages);
        final post = row.readTableOrNull(posts);
        return (message: message, post: post);
      }).watch());
    } catch (_) {}
    return const Stream.empty();
  }

  Future<void> upsertMessage(MessagesCompanion data) async {
    try {
      await db.into(messages).insertOnConflictUpdate(data);
    } catch (_) {}
  }

  Future<List<MessageData>> getUnseenMessages(
    String userId,
    String partnerId,
  ) async {
    try {
      final query = db.select(messages)
        ..where(
          (t) =>
              t.senderId.equals(partnerId) &
              t.receiverId.equals(userId) &
              t.seen.equals(false),
        );
      return await query.get();
    } catch (_) {}
    return [];
  }

  Future<int> deleteById(String messageId) {
    try {
      return (db.delete(messages)..where((t) => t.id.equals(messageId))).go();
    } catch (_) {}
    return Future.value(0);
  }

  Stream<List<({ProfileData profile, MessageData? message})>>
  watchConversationsOf(String currentUserId, String relationStatus) {
    try {
      final query = db.customSelect(
        '''
      WITH my_friends AS (
        SELECT f.id AS relation_id, CASE WHEN f.a_user_id = ? THEN f.b_user_id ELSE f.a_user_id END AS partner_id
        FROM relations f
        WHERE (f.a_user_id = ? OR f.b_user_id = ?) AND f.status = ?
      ),

      ranked_msgs AS (
        SELECT 
          CASE WHEN m.sender_id = ? THEN m.receiver_id ELSE m.sender_id END AS partner_id,
          m.id, m.sender_id, m.receiver_id, m.content, m.emoji, m.seen, m.share_id, m.available, m.created_at, m.updated_at,
          ROW_NUMBER() OVER (
            PARTITION BY CASE WHEN m.sender_id = ? THEN m.receiver_id ELSE m.sender_id END
            ORDER BY m.created_at DESC, m.id DESC
          ) AS rn
        FROM messages m
        WHERE (m.sender_id = ? OR m.receiver_id = ?) AND m.available = 1
      )

      SELECT 
        p.id AS partner_id, p.profile_id AS partner_profile_id, p.username AS partner_username, p.first_name AS partner_first_name, p.last_name AS partner_last_name, 
        p.avatar_url AS partner_avatar_url, p.visible AS partner_visible, p.created_at AS partner_created_at, p.updated_at AS partner_updated_at,
        rm.id AS message_id, rm.sender_id AS message_sender_id, rm.receiver_id AS message_receiver_id, rm.content AS message_content, 
        rm.emoji AS message_emoji, rm.share_id AS message_share_id, rm.seen AS message_seen, rm.available AS message_available, rm.created_at AS message_created_at, 
        rm.updated_at AS message_updated_at
      FROM my_friends mf
        JOIN profiles p ON p.id = mf.partner_id
        LEFT JOIN ranked_msgs rm ON rm.partner_id = mf.partner_id AND rm.rn = 1
      ORDER BY (rm.created_at IS NULL), rm.created_at DESC, rm.id DESC
      ''',
        variables: [
          Variable(currentUserId),
          Variable(currentUserId),
          Variable(currentUserId),
          Variable(relationStatus),
          Variable(currentUserId),
          Variable(currentUserId),
          Variable(currentUserId),
          Variable(currentUserId),
        ],
        readsFrom: {relations, profiles, messages},
      );

      return query.watch().map((rows) {
        return rows.map((row) {
          final profile = ProfileData(
            id: row.read<String>('partner_id'),
            profileId: row.read<String>('partner_profile_id'),
            username: row.read<String>('partner_username'),
            firstName: row.read<String>('partner_first_name'),
            lastName: row.read<String>('partner_last_name'),
            avatarUrl: row.readNullable<String>('partner_avatar_url'),
            visible: row.read<bool>('partner_visible'),
            createdAt: row.read<int>('partner_created_at'),
            updatedAt: row.read<int>('partner_updated_at'),
          );

          MessageData? message;
          final messageId = row.readNullable<String>('message_id');
          if (messageId != null) {
            message = MessageData(
              id: messageId,
              senderId: row.read<String>('message_sender_id'),
              receiverId: row.read<String>('message_receiver_id'),
              content: row.read<String>('message_content'),
              shareId: row.readNullable<String>('message_share_id'),
              emoji: row.readNullable<String>('message_emoji'),
              seen: row.read<bool>('message_seen'),
              available: row.read<bool>('message_available'),
              createdAt: row.read<int>('message_created_at'),
              updatedAt: row.read<int>('message_updated_at'),
            );
          }

          return (profile: profile, message: message);
        }).toList();
      });
    } catch (_) {}
    return Stream.value([]);
  }
}

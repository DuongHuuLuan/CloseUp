import 'dart:async';

import 'package:locket_clone/core/data/services/database_service.dart';
import 'package:locket_clone/features/chat/entities/conversation.dart';
import 'package:locket_clone/features/chat/repositories/conversation_repo.dart';
import 'package:locket_clone/features/friends/models/friend.dart';

class ConversationRepoImpl implements ConversationRepository {
  ConversationRepoImpl(this.sql, this.events);

  SQLiteService sql;
  final String currentUserId = "1";
  final DbEvents events;

  @override
  Future<List<Conversation>> getChats() async {
    final db = await sql.database;
    final rows = await db.rawQuery(
      '''
    WITH last_msg AS (
      SELECT m.*,
             ROW_NUMBER() OVER (
               PARTITION BY m.conversation_id
               ORDER BY m.created_at DESC, m.id DESC
             ) rn
      FROM messages m
    )
    SELECT c.id AS conversation_id,
           -- xác định partnerId: nếu aUserId = current thì bUserId ngược lại
           CASE WHEN c.a_user_id = ? THEN c.b_user_id ELSE c.a_user_id END AS partner_id,
           u.username AS partner_username,
           u.first_name AS partner_first,
           u.last_name AS partner_last,
           u.avatar_url AS partner_avatar,
           lm.content AS last_message,
           lm.created_at AS last_created_at,
           -- unread: nếu partner gửi sau last_read của current
           CASE
             WHEN (c.a_user_id = ? AND lm.sender_id != ? AND (c.a_last_read IS NULL OR lm.created_at > c.a_last_read)) THEN 1
             WHEN (c.b_user_id = ? AND lm.sender_id != ? AND (c.b_last_read IS NULL OR lm.created_at > c.b_last_read)) THEN 1
             ELSE 0
           END AS unread
    FROM conversations c
    LEFT JOIN last_msg lm ON lm.conversation_id = c.id AND lm.rn = 1
    LEFT JOIN users u ON u.id = (CASE WHEN c.a_user_id = ? THEN c.b_user_id ELSE c.a_user_id END)
    ORDER BY COALESCE(lm.created_at, 0) DESC;
  ''',
      [
        currentUserId,
        currentUserId,
        currentUserId,
        currentUserId,
        currentUserId,
        currentUserId,
      ],
    );

    return rows.map((r) {
      final partner = Friend(
        friendId: r['partner_id'] as String,
        username: r['partner_username'] as String,
        firstName: r['partner_first'] as String,
        lastName: r['partner_last'] as String,
        avatarUrl: r['partner_avatar'] as String?,
      );

      ConversationInfo? info;
      if (r['last_message'] != null) {
        info = ConversationInfo(
          lastMessage: r['last_message'] as String,
          lastUpdate: DateTime.fromMillisecondsSinceEpoch(
            r['last_created_at'] as int,
          ),
          unread: (r['unread'] as int) == 1,
        );
      }

      return Conversation(
        conversationId: r['conversation_id'] as String,
        partner: partner,
        info: info,
      );
    }).toList();
  }

  @override
  Stream<List<Conversation>> watchChats() {
    return events.stream
        .where((event) => event is ConversationListChanged)
        .asyncMap((_) => getChats());
  }

  @override
  Future<Conversation> getConversationById(String conversationId) async {
    final db = await sql.database;
    final rows = await db.rawQuery(
      '''
      SELECT c.id AS conversation_id,
             -- xác định partnerId: nếu aUserId = current thì bUserId ngược lại
             CASE WHEN c.a_user_id = ? THEN c.b_user_id ELSE c.a_user_id END AS partner_id,
             u.username AS partner_username,
             u.first_name AS partner_first,
             u.last_name AS partner_last,
             u.avatar_url AS partner_avatar
      FROM conversations c
      LEFT JOIN users u ON u.id = (CASE WHEN c.a_user_id = ? THEN c.b_user_id ELSE c.a_user_id END)
      WHERE c.id = ?
    ''',
      [currentUserId, currentUserId, conversationId],
    );

    if (rows.isEmpty) {
      throw Exception('Conversation not found');
    }

    final r = rows.first;
    final partner = Friend(
      friendId: r['partner_id'] as String,
      username: r['partner_username'] as String,
      firstName: r['partner_first'] as String,
      lastName: r['partner_last'] as String,
      avatarUrl: r['partner_avatar'] as String?,
    );

    return Conversation(
      conversationId: r['conversation_id'] as String,
      partner: partner,
    );
  }

  @override
  void dispose() {}
}

sealed class DbEvent {}

class MessageChanged extends DbEvent {
  final String conversationId;
  MessageChanged(this.conversationId);
}

class ConversationListChanged extends DbEvent {
  ConversationListChanged();
}

class DbEvents {
  final _c = StreamController<DbEvent>.broadcast();
  void emit(DbEvent e) => _c.add(e);
  Stream<DbEvent> get stream => _c.stream;
  void dispose() => _c.close();
}

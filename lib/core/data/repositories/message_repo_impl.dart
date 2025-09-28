import 'package:locket_clone/core/data/repositories/conversation_repo_impl.dart';
import 'package:locket_clone/core/data/services/database_service.dart';
import 'package:locket_clone/features/chat/entities/message.dart';
import 'package:locket_clone/features/chat/repositories/message_repo.dart';
import 'package:uuid/uuid.dart';

class MessageRepoImpl implements MessageRepository {
  final SQLiteService sql;
  final String currentUserId = '1';
  final DbEvents events;

  MessageRepoImpl(this.sql, this.events);

  @override
  Stream<List<Message>> watchMessages(String conversationId) {
    return events.stream
        .where(
          (event) =>
              event is MessageChanged && event.conversationId == conversationId,
        )
        .asyncMap((event) => getMessages(conversationId));
  }

  @override
  Future<List<Message>> getMessages(String conversationId) async {
    final db = await sql.database;
    final rows = await db.rawQuery(
      '''
        SELECT
          m.id           AS m_id,
          m.sender_id    AS m_sender_id,
          m.content      AS m_text,
          m.created_at   AS m_created_at,
          m.status       AS m_status,
          m.emoji       AS m_emoji,
          s.id           AS s_id,
          s.created_at   AS s_created_at,
          c.image_url    AS c_image_url
        FROM messages m
          LEFT JOIN shares   s ON s.id  = m.closeup_reply_id
          LEFT JOIN closeups c ON c.id  = s.closeup_id
        WHERE m.conversation_id = ?
        ORDER BY m.created_at DESC
      ''',
      [conversationId],
    );

    return rows.map((row) => _rowToMessages(row, currentUserId)).toList();
  }

  @override
  Future<bool> revokeMessage(String friendId, String messageId) {
    return Future.value(true);
  }

  @override
  Future<bool> sendEmoji(String friendId, String messageId, String emoji) {
    return Future.value(true);
  }

  @override
  Future<bool> sendMessage(String conversationId, String text) async {
    String? emoji;
    String? replyShareId;
    DateTime? at;
    MessageStatus initialStatus = MessageStatus.pending;

    final now = at ?? DateTime.now();
    final nowMs = now.millisecondsSinceEpoch;
    final id = const Uuid().v7();

    final db = await sql.database;

    await db.transaction((txn) async {
      // 1) Insert message
      await txn.insert('messages', {
        'id': id,
        'conversation_id': conversationId,
        'sender_id': currentUserId,
        'content': text,
        'emoji': emoji,
        'closeup_reply_id': replyShareId,
        'status': _statusToInt(initialStatus), // 0=pending
        'created_at': nowMs,
      });

      // 2) Update last_read cho người gửi trong conversations
      final conv = await txn.query(
        'conversations',
        where: 'id=?',
        whereArgs: [conversationId],
        limit: 1,
      );
      if (conv.isNotEmpty) {
        final aUserId = conv.first['a_user_id'] as String;
        final field = (aUserId == currentUserId)
            ? 'a_last_read'
            : 'b_last_read';
        await txn.update(
          'conversations',
          {field: nowMs},
          where: 'id=?',
          whereArgs: [conversationId],
        );
      }
    });

    events.emit(MessageChanged(conversationId));
    events.emit(ConversationListChanged());

    // 3) Đọc lại message vừa tạo (JOIN shares + closeups) để map domain
    final row = await db.rawQuery(_selectOneSql, [id]);
    return row.isNotEmpty;
  }

  // ---- mapping & SQL ----

  static const String _selectOneSql = '''
SELECT
  m.id           AS m_id,
  m.sender_id    AS m_sender_id,
  m.content      AS m_text,
  m.created_at   AS m_created_at,
  m.status       AS m_status,
  m.emoji        AS m_emoji,
  s.id           AS s_id,
  s.created_at   AS s_created_at,
  c.image_url    AS c_image_url
FROM messages m
LEFT JOIN shares   s ON s.id  = m.closeup_reply_id
LEFT JOIN closeups c ON c.id  = s.closeup_id
WHERE m.id = ?
''';

  int _statusToInt(MessageStatus s) {
    switch (s) {
      case MessageStatus.pending:
        return 0;
      case MessageStatus.success:
        return 1;
      case MessageStatus.failed:
        return 2;
    }
  }

  @override
  void dispose() {}

  Message _rowToMessages(Map<String, Object?> r, String currentUserId) {
    final senderId = r['m_sender_id'] as String;
    final role = senderId == currentUserId
        ? MessageRole.me
        : MessageRole.friend;

    final status = switch (r['m_status'] as int? ?? -1) {
      0 => MessageStatus.pending,
      1 => MessageStatus.success,
      2 => MessageStatus.failed,
      _ => MessageStatus.failed,
    };

    LocketReply? reply;
    final shareId = r['s_id'] as String?;
    if (shareId != null) {
      reply = LocketReply(
        shareId: shareId,
        imageUrl: (r['c_image_url'] as String?) ?? '',
        timestamp: DateTime.fromMillisecondsSinceEpoch(
          (r['s_created_at'] as int?) ?? 0,
        ),
      );
    }

    return Message(
      messageId: r['m_id'] as String,
      text: (r['m_text'] as String?) ?? '',
      role: role,
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        (r['m_created_at'] as int?) ?? 0,
      ),
      status: status,
      emoji: r['m_emoji'] as String?,
      closeUpReply: reply,
    );
  }
}

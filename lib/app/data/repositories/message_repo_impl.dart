import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/app_database.dart';
import 'package:locket_clone/app/core/database/daos.dart';
import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:uuid/uuid.dart';

class MessageRepoImpl implements MessageRepository {
  final MessagesDao messagesDao;
  final String currentUserId;
  final Uuid uuid = const Uuid();

  MessageRepoImpl({required this.messagesDao, required this.currentUserId});

  @override
  Stream<List<Message>> watchMessages(String partnerId) {
    return messagesDao.watchMessages(currentUserId, partnerId);
  }

  @override
  Future<List<Message>> getMessages(String partnerId) {
    return messagesDao.getMessages(currentUserId, partnerId);
  }

  @override
  Future<bool> sendMessage(String partnerId, String content) async {
    try {
      final now = DateTime.now();
      final id = uuid.v4();

      await messagesDao.insertMessage(
        MessagesCompanion(
          id: Value(id),
          senderId: Value(currentUserId),
          receiverId: Value(partnerId),
          content: Value(content),
          shareId: const Value(null),
          emoji: const Value(null),
          status: Value(MessageStatus.unread.index),
          createdAt: Value(now.millisecondsSinceEpoch),
          updatedAt: Value(now.millisecondsSinceEpoch),
        ),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> sendEmoji(String messageId, String emoji) async {
    try {
      final changed = await messagesDao.setEmoji(
        messageId: messageId,
        emoji: emoji,
        updatedAt: DateTime.now(),
      );
      return changed > 0;
    } catch (_) {
      return false;
    }
  }

  /// "Revoke" theo schema hiện tại sẽ là **xóa** tin nhắn.
  /// (Nếu bạn muốn "thu hồi mềm", ta cần thêm status=revoked hoặc cột is_deleted.)
  @override
  Future<bool> revokeMessage(String messageId) async {
    try {
      final deleted = await messagesDao.deleteById(messageId);
      return deleted > 0;
    } catch (_) {
      return false;
    }
  }

  @override
  void dispose() {
    // Không giữ stream riêng ở repo, nên không cần hủy gì.
    // AppDatabase nên được đóng ở tầng cao hơn khi app tắt.
  }
}

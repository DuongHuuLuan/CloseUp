import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/converters.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/drift/services/message_service.dart';
import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:uuid/uuid.dart';

class MessageRepoImpl implements MessageRepository {
  final DriftMessageService _localService;
  final String _currentUserId;
  final Uuid uuid = const Uuid();

  MessageRepoImpl(DriftBase drift, this._currentUserId)
    : _localService = DriftMessageService(drift);

  @override
  Stream<List<MessageItem>> watchMessages(String partnerId) {
    return _localService.watchMessages(_currentUserId, partnerId).map((
      dataList,
    ) {
      return dataList.map((data) {
        return (message: data.message.toDomain(), post: data.post?.toDomain());
      }).toList();
    });
  }

  @override
  Future<List<MessageItem>> getMessages(String partnerId) {
    return watchMessages(partnerId).first;
  }

  @override
  Future<bool> sendMessage(String partnerId, String content) async {
    final id = uuid.v4();
    final status = MessageStatus.pending;
    final now = DateTime.now();

    final message = Message(
      id: id,
      senderId: _currentUserId,
      receiverId: partnerId,
      content: content,
      status: status,
      createdAt: now,
      updatedAt: now,
      emoji: null,
      shareId: null,
    );

    try {
      await _localService.insertMessage(message.toData());
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> sendEmoji(String messageId, String emoji) async {
    try {
      final changed = await _localService.setEmoji(
        _currentUserId,
        messageId,
        emoji,
        DateTime.now().toInt(),
      );
      return changed > 0;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> revokeMessage(String messageId) async {
    try {
      final deleted = await _localService.deleteById(_currentUserId, messageId);
      return deleted > 0;
    } catch (_) {
      return false;
    }
  }

  @override
  void dispose() {}
}

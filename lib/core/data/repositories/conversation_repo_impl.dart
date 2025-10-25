import 'dart:async';
import 'package:locket_clone/features/auth/entities/user.dart';
import 'package:locket_clone/features/chat/entities/conversation.dart';
import 'package:locket_clone/features/chat/entities/message.dart';
import 'package:locket_clone/features/chat/repositories/conversation_repo.dart';
import 'package:locket_clone/features/friends/models/friend.dart';
import '../../database/daos.dart';

class ConversationRepoImpl implements ConversationRepository {
  final ConversationsDao _dao;
  final String _currentUserId;

  StreamSubscription<List<Conversation>>? _sub;

  ConversationRepoImpl({
    required ConversationsDao dao,
    required String currentUserId,
  }) : _dao = dao,
       _currentUserId = currentUserId;

  /// Stream realtime: 1 query cho toàn bộ danh sách hội thoại
  @override
  Stream<List<Conversation>> watchConversations() {
    return _dao
        .watchFriendConversations(_currentUserId, FriendStatus.accepted.index)
        .map((dataList) {
          return dataList.map((data) {
            final userData = data.user;
            final messageData = data.message;

            final partner = User(
              userId: userData.id,
              username: userData.username,
              firstName: userData.firstName,
              lastName: userData.lastName,
              avatarUrl: userData.avatarUrl,
            );

            final lastestMessage = (messageData != null)
                ? Message(
                    messageId: messageData.id,
                    content: messageData.content,
                    timestamp: DateTime.fromMillisecondsSinceEpoch(
                      messageData.createdAt,
                    ),
                    role: messageData.senderId == _currentUserId
                        ? MessageRole.me
                        : MessageRole.partner,
                    status: MessageStatus.values[messageData.status],
                  )
                : null;

            return Conversation(
              partner: partner,
              latestMessage: lastestMessage,
            );
          }).toList();
        });
  }

  /// One-shot: lấy danh sách hội thoại một lần
  @override
  Future<List<Conversation>> getConversations() async {
    final friendStatus = FriendStatus.accepted.index;
    return _dao.getFriendConversations(_currentUserId, friendStatus).then((
      dataList,
    ) {
      return dataList.map((data) {
        final userData = data.user;
        final messageData = data.message;

        final partner = User(
          userId: userData.id,
          username: userData.username,
          firstName: userData.firstName,
          lastName: userData.lastName,
          avatarUrl: userData.avatarUrl,
        );

        final lastestMessage = (messageData != null)
            ? Message(
                messageId: messageData.id,
                content: messageData.content,
                timestamp: DateTime.fromMillisecondsSinceEpoch(
                  messageData.createdAt,
                ),
                role: messageData.senderId == _currentUserId
                    ? MessageRole.me
                    : MessageRole.partner,
                status: MessageStatus.values[messageData.status],
              )
            : null;

        return Conversation(partner: partner, latestMessage: lastestMessage);
      }).toList();
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
  }
}

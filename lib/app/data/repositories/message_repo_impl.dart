import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';

class MessageRepoImpl implements MessageRepository {
  final LocalDataSource _local;
  final RemoteDataSource _remote;

  MessageRepoImpl(DataSource source)
    : _local = source.local,
      _remote = source.remote;

  String? get _userId => _remote.userId;

  @override
  Stream<List<MessageItem>> watchMessages(String partnerId) {
    if (_userId == null) return Stream.value([]);

    return _local.messageService
        .watchMessages(_userId!, partnerId)
        .map(
          (dataList) => dataList
              .map(
                (data) => (
                  message: data.message.toMessageModel(),
                  post: data.post?.toPostModel(),
                ),
              )
              .toList(),
        );
  }

  @override
  Future<void> sendMessage(String partnerId, String content) {
    if (_userId == null) return Future.value();

    final message = Message(
      id: '',
      senderId: _userId!,
      receiverId: partnerId,
      content: content,
      shareId: null,
      emoji: null,
      seen: false,
      available: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return _remote.messageService.createMessage(message.toJson());
  }

  @override
  Future<void> sendEmoji(Message message, String? emoji) {
    if (_userId == null) return Future.value();

    final messageUpdate = message.copyWith(emoji: emoji);

    return _remote.messageService.updateMessage(
      message.id,
      messageUpdate.toJson(),
    );
  }

  @override
  Future<void> recallMessage(Message message) async {
    if (_userId == null) return Future.value();

    final messageRevoke = message.copyWith(available: false);

    await _remote.messageService.updateMessage(
      message.id,
      messageRevoke.toJson(),
    );
  }

  @override
  Future<void> seenMessages(List<MessageItem> messages) async {
    if (_userId == null || messages.isEmpty) return Future.value();

    for (final item in messages) {
      final message = item.message;
      if (!message.seen && message.receiverId == _userId) {
        final updatedMessage = message.copyWith(seen: true);
        await _remote.messageService.updateMessage(
          message.id,
          updatedMessage.toJson(),
        );
      }
    }
  }

  @override
  Stream<List<({Profile profile, Message? message})>> watchConversations() {
    if (_userId == null) return Stream.value([]);

    final status = RelationStatus.accepted;
    return _local.messageService
        .watchConversationsOf(_userId!, status)
        .map(
          (rows) => rows
              .map(
                (row) => (
                  profile: row.profile.toProfileModel(),
                  message: row.message?.toMessageModel(),
                ),
              )
              .toList(),
        );
  }

  @override
  Future<List<({Profile profile, Message? message})>> getConversations() async {
    return watchConversations().first;
  }
}

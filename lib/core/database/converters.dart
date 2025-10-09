import 'package:drift/drift.dart';
import 'package:locket_clone/features/chat/entities/message.dart';
import 'package:locket_clone/features/friends/models/friend.dart';

class EpochDateTimeConverter extends TypeConverter<DateTime, int> {
  const EpochDateTimeConverter();
  @override
  DateTime fromSql(int fromDb) =>
      DateTime.fromMillisecondsSinceEpoch(fromDb, isUtc: true).toLocal();
  @override
  int toSql(DateTime value) => value.toUtc().millisecondsSinceEpoch;
}

class FriendStatusConverter extends TypeConverter<FriendStatus, int> {
  const FriendStatusConverter();
  @override
  FriendStatus fromSql(int fromDb) => FriendStatus.values[fromDb];
  @override
  int toSql(FriendStatus value) => value.index;
}

class MessageStatusConverter extends TypeConverter<MessageStatus, int> {
  const MessageStatusConverter();
  @override
  MessageStatus fromSql(int fromDb) => MessageStatus.values[fromDb];
  @override
  int toSql(MessageStatus value) => value.index;
}

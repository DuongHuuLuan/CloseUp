import 'package:locket_clone/app/domain/models/friend.dart';
import 'package:locket_clone/app/domain/models/message.dart';

extension LocalDateTimeToInt on DateTime {
  int toInt() => toUtc().millisecondsSinceEpoch;
}

extension LocalIntToDateTime on int {
  DateTime toDateTime() =>
      DateTime.fromMillisecondsSinceEpoch(this, isUtc: true).toLocal();
}

extension LocalFriendStatusToInt on FriendStatus {
  int toInt() => index;
}

extension LocalIntToFriendStatus on int {
  FriendStatus toFriendStatus() => FriendStatus.values[this];
}

extension LocalMessageStatusToInt on MessageStatus {
  int toInt() => index;
}

extension LocalIntToMessageStatus on int {
  MessageStatus toMessageStatus() => MessageStatus.values[this];
}

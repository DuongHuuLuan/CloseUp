import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/models/message.dart';

extension LocalDateTimeToInt on DateTime {
  int toInt() => toUtc().millisecondsSinceEpoch;
}

extension LocalIntToDateTime on int {
  DateTime toDateTime() =>
      DateTime.fromMillisecondsSinceEpoch(this, isUtc: true).toLocal();
}

extension LocalRelationStatusToInt on RelationStatus {
  int toInt() => index;
}

extension LocalIntToRelationStatus on int {
  RelationStatus toRelationStatus() => RelationStatus.values[this];
}

extension LocalMessageStatusToInt on MessageStatus {
  int toInt() => index;
}

extension LocalIntToMessageStatus on int {
  MessageStatus toMessageStatus() => MessageStatus.values[this];
}

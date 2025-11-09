import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/message.dart';

class Conversation {
  final Profile partner;
  final Message? latestMessage;

  Conversation({required this.partner, this.latestMessage});
}

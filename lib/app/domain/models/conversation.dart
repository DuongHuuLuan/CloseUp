import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/domain/models/message.dart';

class Conversation {
  final User partner;
  final Message? latestMessage;

  Conversation({required this.partner, this.latestMessage});
}

import 'package:locket_clone/features/auth/entities/user.dart';
import 'package:locket_clone/features/chat/entities/message.dart';

class Conversation {
  final User partner;
  final Message? latestMessage;

  Conversation({required this.partner, this.latestMessage});
}

import 'package:locket_clone/features/auth/entities/user.dart';

enum FriendStatus { pending, accepted, blocked }

class Friend {
  final User user;
   final FriendStatus status;

  Friend({required this.status, required this.user});
}

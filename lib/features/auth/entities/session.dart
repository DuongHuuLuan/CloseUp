import 'package:locket_clone/features/auth/entities/user.dart';

class Session {
  final User user;
  final String deviceId;

  const Session({
    required this.user,
    required this.deviceId,
  });
}
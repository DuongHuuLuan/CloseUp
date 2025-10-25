import 'package:locket_clone/app/domain/models/user.dart';

class Session {
  final User user;
  final String deviceId;

  const Session({
    required this.user,
    required this.deviceId,
  });
}
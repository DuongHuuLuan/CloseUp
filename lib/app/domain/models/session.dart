import 'package:locket_clone/app/domain/models/profile.dart';

class Session {
  final Profile user;
  final String deviceId;

  const Session({required this.user, required this.deviceId});
}

import 'package:locket_clone/app/domain/models/session.dart';
import 'package:locket_clone/app/domain/models/profile.dart';

abstract class AuthRepository {
  Future<Session> login(
    String email,
    String password, {
    required String deviceId,
  });
  Future<Profile> me();
  Future<void> logout({bool allDevices = false});
  Future<void> refreshIfPossible();
}

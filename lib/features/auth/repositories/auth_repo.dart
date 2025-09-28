import 'package:locket_clone/features/auth/entities/session.dart';
import 'package:locket_clone/features/auth/entities/user.dart';

abstract class AuthRepository {
Future<Session> login(String email, String password, {required String deviceId});
Future<User> me();
Future<void> logout({bool allDevices = false});
Future<void> refreshIfPossible();
}
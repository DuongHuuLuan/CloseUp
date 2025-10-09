import 'package:locket_clone/features/auth/entities/session.dart';
import 'package:locket_clone/features/auth/entities/user.dart';
import 'package:locket_clone/features/auth/repositories/auth_repo.dart';
import 'package:pocketbase/pocketbase.dart';

class AuthRepositoryImpl implements AuthRepository {
  final PocketBase pb;
  AuthRepositoryImpl(this.pb);

  @override
  Future<Session> login(String email, String password, {required String deviceId}) async {
    final authData = await pb.collection('accounts').authWithPassword(email, password);
    final record = authData.record;

    final user = User(
      userId: record.id,
      username: record.getStringValue('username'),
      firstName: record.getStringValue('firstName'),
      lastName: record.getStringValue('lastName'),
      avatarUrl: record.getStringValue('avatar'),
    );

    return Session(user: user, deviceId: deviceId);
  }

  @override
  Future<User> me() async {
    final m = pb.authStore.record;
    if (m == null) throw StateError('Not authenticated');
    return User(
      userId: m.id,
      username: m.getStringValue('username'),
      firstName: m.getStringValue('firstName'),
      lastName: m.getStringValue('lastName'),
      avatarUrl: m.getStringValue('avatar'),
    );
  }

  @override
  Future<void> logout({bool allDevices = false}) async {
    pb.authStore.clear(); // xoá token + record trong store (và AsyncAuthStore sẽ clear persisted)
  }

  @override
  Future<void> refreshIfPossible() async {
    try {
      if (pb.authStore.isValid) {
        await pb.collection('users').authRefresh();
      }
    } catch (_) {}
  }
}

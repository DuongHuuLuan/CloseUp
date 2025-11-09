import 'package:locket_clone/app/domain/models/session.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/auth_repo.dart';
import 'package:pocketbase/pocketbase.dart';

class AuthRepositoryImpl implements AuthRepository {
  final PocketBase pb;
  AuthRepositoryImpl(this.pb);

  @override
  Future<Session> login(
    String email,
    String password, {
    required String deviceId,
  }) async {
    final authData = await pb
        .collection('accounts')
        .authWithPassword(email, password);
    final record = authData.record;

    final user = Profile(
      id: record.id,
      username: record.getStringValue('username'),
      firstName: record.getStringValue('firstName'),
      lastName: record.getStringValue('lastName'),
      avatarUrl: record.getStringValue('avatar'),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return Session(user: user, deviceId: deviceId);
  }

  @override
  Future<Profile> me() async {
    final m = pb.authStore.record;
    if (m == null) throw StateError('Not authenticated');
    return Profile(
      id: m.id,
      username: m.getStringValue('username'),
      firstName: m.getStringValue('firstName'),
      lastName: m.getStringValue('lastName'),
      avatarUrl: m.getStringValue('avatar'),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> logout({bool allDevices = false}) async {
    pb.authStore.clear();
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

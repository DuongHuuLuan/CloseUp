import 'package:drift/drift.dart';
import 'package:locket_clone/core/database/app_database.dart';
import 'package:locket_clone/features/auth/entities/user.dart';
import 'package:locket_clone/features/settings/entities/profile.dart';
import 'package:locket_clone/features/settings/repositories/profile_repo.dart';
import 'package:locket_clone/core/database/daos.dart';

class ProfileRepoImpl implements ProfileRepository {
  final String currentUserId;
  final UsersDao dao;
  ProfileRepoImpl({required this.currentUserId, required this.dao});

  Stream<UserData?> _watchCurrentUserLocal() {
    return dao
        .watchAll()
        .map((user) {
          try {
            return user.firstWhere((user) => user.id == currentUserId);
          } on StateError {
            return null;
          }
        })
        .where((user) => user != null);
  }

  @override
  Stream<Profile> watchUserProfile() {
    final localUserStream = _watchCurrentUserLocal();
    return localUserStream.map((userData) {
      if (userData == null) {
        throw StateError('Không tìm thấy dữ liệu người dùng cục bộ.');
      }

      final userEntity = User(
        userId: userData.id,
        username: userData.username,
        firstName: userData.firstName,
        lastName: userData.lastName,
        avatarUrl: userData.avatarUrl,
      );

      return Profile(
        user: userEntity,
        email: 'u0@gmail.com',
        isLocketGold: true,
        enableChain: false,
      );
    });
  }

  @override
  Future<void> updateUserName({
    required String newFirstName,
    required String newLastName,
  }) async {
    final updatedCompanion = UsersCompanion(
      id: Value(currentUserId),
      firstName: Value(newFirstName),
      lastName: Value(newLastName),
      updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
    );
    await dao.upsertUser(updatedCompanion);
  }

  @override
  Future<void> updateEmail({required String newEmail}) async {}

  @override
  Future<void> updateChainSetting({required bool enable}) async {}

  @override
  Future<void> logout() async {
    await dao.deleteById(currentUserId);
  }

  @override
  Future<void> deleteAccount() async {
    await dao.deleteById(currentUserId);
  }
}

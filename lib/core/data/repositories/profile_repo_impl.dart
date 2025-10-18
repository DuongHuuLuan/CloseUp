import 'package:drift/drift.dart';
import 'package:locket_clone/core/data/services/pocketbase_service.dart';
import 'package:locket_clone/core/database/app_database.dart';
import 'package:locket_clone/features/auth/entities/user.dart';
import 'package:locket_clone/features/settings/entities/profile.dart';
import 'package:locket_clone/features/settings/repositories/profile_repo.dart';
import 'package:locket_clone/core/database/daos.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:rxdart/rxdart.dart';

class ProfileRepoImpl implements ProfileRepository {
  final String currentUserId;
  final UsersDao dao;
  final PocketBaseService pd;
  ProfileRepoImpl({
    required this.currentUserId,
    required this.dao,
    required this.pd,
  });

  Stream<UserData?> _watchCurrentUserLocal() {
    return dao
        .watchAll()
        .map((user) {
          return user.firstWhere(
            (user) => user.id == currentUserId,
            orElse: () => null as UserData,
          );
        })
        .where((user) => user != null);
  }

  @override
  Stream<Profile> watchUserProfile() {
    final localUserStream = _watchCurrentUserLocal();
    final authRefreshTrigger = pd.authChanges.startWith(pd.isAuthenticated);

    return Rx.combineLatest2(localUserStream, authRefreshTrigger, (
      UserData? userData,
      bool isAuthenticated,
    ) {
      if (userData == null || !isAuthenticated) {
        throw StateError('Trạng thái xác hoặc dữ liệu cục bộ không hợp lệ.');
      }

      final RecordModel? authRecord = pd.pb.authStore.model;
      final isRecord = authRecord != null && authRecord.data.isNotEmpty;

      final userEntity = User(
        userId: userData.id,
        username: userData.username,
        firstName: userData.firstName,
        lastName: userData.lastName,
        avatarUrl: userData.avatarUrl,
      );

      return Profile(
        user: userEntity,
        email: isRecord ? authRecord.data['email'] as String? : null,
        isLocketGold: isRecord
            ? authRecord.data['isLocketGold'] as bool? ?? false
            : false,
        enableChain: isRecord
            ? authRecord!.data['enableChain'] as bool? ?? false
            : false,
      );
    });
  }

  @override
  Future<void> updateUserName({
    required String newFirstName,
    required String newLastName,
  }) async {
    final Map<String, dynamic> updateBody = {
      'firstName': newFirstName,
      'lastName': newLastName,
    };

    final RecordModel updatedRecord = await pd.update(
      'users',
      currentUserId,
      body: updateBody,
    );

    final updatedCompanion = UsersCompanion(
      id: Value(currentUserId),
      firstName: Value(updatedRecord.data['firstName'] as String),
      lastName: Value(updatedRecord.data['lastName'] as String),
      updatedAt: Value(DateTime.now()),
    );
    await dao.upsertUser(updatedCompanion);
  }

  @override
  Future<void> updateEmail({required String newEmail}) async {
    // cần có phương thức updateUserEmail trong PocketBaseService
  }

  @override
  Future<void> updateChainSetting({required bool enable}) async {
    await pd.update('users', currentUserId, body: {'enableChain': enable});
  }

  @override
  Future<void> logout() async {
    await pd.logout();
    await dao.deleteById(currentUserId);
  }

  @override
  Future<void> deleteAccount() async {
    await pd.delete('users', currentUserId);
    await dao.deleteById(currentUserId);
    await pd.logout();
  }
}

import 'package:locket_clone/app/data/sources/local/services/mappers.dart';
import 'package:locket_clone/app/data/sources/local/services/user_service.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';

class ProfileRepoImpl implements ProfileRepository {
  final DriftUserService _localService;
  final String _currentUserId;

  ProfileRepoImpl(DriftBase drift, this._currentUserId)
    : _localService = DriftUserService(drift);

  @override
  Stream<ProfileItem?> watchUserProfile() {
    return _localService
        .watchById(_currentUserId)
        .map(
          (user) => user == null
              ? null
              : (
                  user: user.toDomain(),
                  email: null,
                  isLocketGold: false,
                  enableChain: false,
                ),
        );
  }

  @override
  Future<int> updateUserName({
    required String newFirstName,
    required String newLastName,
  }) async {
    return _localService.updateName(
      id: _currentUserId,
      newFirstName: newFirstName,
      newLastName: newLastName,
    );
  }

  @override
  Future<void> updateEmail({required String newEmail}) async {
    // cần có shared preference và pocketbase
  }

  @override
  Future<void> updateChainSetting({required bool enable}) async {
    // cần có shared preference và pocketbase
  }

  @override
  Future<void> logout() async {
    // cần có shared preference và pocketbase
  }

  @override
  Future<void> deleteAccount() async {
    // cần có shared preference và pocketbase
  }
}

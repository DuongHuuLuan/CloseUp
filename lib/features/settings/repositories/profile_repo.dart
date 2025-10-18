import 'package:locket_clone/features/settings/entities/profile.dart';

abstract class ProfileRepository {
  Stream<Profile> watchUserProfile();
  Future<void> updateUserName({
    required String newFirstName,
    required String newLastName,
  });
  Future<void> updateEmail({required String newEmail});
  Future<void> updateChainSetting({required bool enable});
  Future<void> logout();
  Future<void> deleteAccount();
}

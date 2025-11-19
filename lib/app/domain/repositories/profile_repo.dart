import 'package:locket_clone/app/domain/models/profile.dart';

abstract class ProfileRepository {
  Future<Profile?> getMyProfile();
  Stream<Profile?> watchMyProfile();
  Future<Profile?> getProfile(String partnerId);
  Stream<Profile?> watchProfile(String partnerId);
  Future<Profile?> searchProfiles(String username);
  Future<void> updateName(Profile profile, String firstName, String lastName);
  Future<void> updateEmail({required String newEmail});
  Future<void> changeAvatar(Profile profile, String avatarPath);
  Future<void> updateUsername(Profile profile, String username);
  Future<void> changeVisible(Profile profile, bool isVisible);
  Future<void> changePassword({required String newEmail});
  Future<void> deleteProfile(Profile profile);
}

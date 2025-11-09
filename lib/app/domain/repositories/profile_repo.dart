import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/user.dart';

abstract class ProfileRepository {
  Future<Profile?> getMyProfile();
  Stream<Profile?> watchMyProfile();
  Future<Profile?> getProfile(String partnerId);
  Stream<Profile?> watchProfile(String partnerId);
  Future<Profile?> searchProfiles(String username);
  Future<void> updateName(Profile profile, String frstName, String lastName);
  Future<void> changeAvatar(Profile profile, String avatarPath);
  Future<void> changeVisible(Profile profile, bool isVisible);
  Future<void> deleteProfile(Profile profile);
}

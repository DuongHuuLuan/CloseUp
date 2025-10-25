import 'package:locket_clone/app/domain/models/user.dart';

typedef ProfileItem = ({
  User user,
  String? email,
  bool isLocketGold,
  bool enableChain,
});

abstract class ProfileRepository {
  Stream<ProfileItem?> watchUserProfile();
  Future<void> updateUserName({
    required String newFirstName,
    required String newLastName,
  });
  Future<void> updateEmail({required String newEmail});
  Future<void> updateChainSetting({required bool enable});
  Future<void> logout();
  Future<void> deleteAccount();
}

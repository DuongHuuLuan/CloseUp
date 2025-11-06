import 'package:locket_clone/app/domain/models/plugin.dart'; // Giả định là PluginModel
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/domain/models/log.dart';

typedef ProfileItem = ({
  User user,
  String? email,
  bool isLocketGold,
  bool enableChain,
});

abstract class ProfileRepository {
  Stream<ProfileItem?> watchUserProfile();

  // Logic Profile
  Future<void> updateUserName({
    required String newFirstName,
    required String newLastName,
  });
  Future<void> updateEmail({required String newEmail});
  Future<void> updateChainSetting({required bool enable});
  Future<void> logout();
  Future<void> deleteAccount();

  // Logic plugins
  Future<List<PluginModel>> getInstalledPlugins();
  Future<List<PluginModel>> getAvailablePlugins();
  Future<void> installPlugin(String pluginId, PluginModel plugin);
  Future<void> uninstallPlugin(String pluginId);
  //logic cập nhật ảnh hồ sơ
  Future<void> updateProfilePicture(String imagePath);
  // logic hiển thị phiên bản cập nhật
  Future<List<Log>> loadLogs();
}

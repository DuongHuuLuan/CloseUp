import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/domain/models/plugin.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/domain/repositories/auth_repo.dart';
import 'package:locket_clone/app/domain/repositories/other_repo.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';

class SettingsViewModel extends ChangeNotifier {
  final AuthRepository authRepo;
  final ProfileRepository profileRepo;
  final RelationRepository relationRepo;
  final OtherRepository otherRepo;

  StreamSubscription<Profile?>? _profileSubscription;
  StreamSubscription<List<RelationItem>>? _blockedUsersSubscription;

  User? _user;
  User? get user => _user;

  Profile? _profile;
  Profile? get profile => _profile;

  List<RelationItem> _blockedUsers = [];
  List<RelationItem> get blockedUsers => _blockedUsers;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<PluginModel> _installedPlugins = [];
  List<PluginModel> get installedPlugins => _installedPlugins;

  List<PluginModel> _availablePlugin = [];
  List<PluginModel> get availablePlugins => _availablePlugin;

  SettingsViewModel(
    this.authRepo,
    this.profileRepo,
    this.relationRepo,
    this.otherRepo,
  ) {
    _profileSubscription = profileRepo.watchMyProfile().listen((data) {
      logd('SettingsViewModel', 'Profile updated: ${data?.id}');
      _profile = data;
      notifyListeners();
    });
    _blockedUsersSubscription = relationRepo.watchRelations().listen((data) {
      logd('SettingsViewModel', 'Blocked users updated: ${data.length}');
      _blockedUsers = data
          .where(
            (item) =>
                (item.relation.status == RelationStatus.aBlock ||
                    item.relation.status == RelationStatus.bBlock) &&
                item.profile.id != _user?.id,
          )
          .toList();
      notifyListeners();
    });
    load();
  }

  Future<void> load() async {
    _isLoading = true;
    _user = authRepo.getUserFromStore();
    _profile = await profileRepo.getMyProfile();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> refreshProfile() async {
    try {
      _profile = await profileRepo.getMyProfile();
      notifyListeners();
    } catch (e) {
      print('[ERROR] refreshProfile: $e');
    }
  }

  Future<void> changeAvatar(String imagePath) async {
    if (_profile == null) return;
    try {
      print("Profile: $_profile");
      await profileRepo.changeAvatar(_profile!, imagePath);

      await refreshProfile();
      notifyListeners();
      print(
        '[DEBUG] SettingsViewModel: New profile avatarUrl = ${_profile?.avatarUrl}',
      );
      notifyListeners();
    } catch (error) {
      _errorMessage = 'Cập nhật ảnh thất bại: ${error.toString()}';
      _isLoading = false;
      notifyListeners();
    } finally {
      if (_isLoading) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> updateName({
    required String firstName,
    required String lastName,
  }) async {
    if (_profile == null) return;

    _isLoading = true;
    _errorMessage = null;

    try {
      await profileRepo.updateName(_profile!, firstName, lastName);
    } catch (error) {
      _errorMessage = 'Cập nhật thất bại: ${error.toString()}';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateEmail({required String email}) async {
    if (_user == null) return;

    _isLoading = true;

    try {
      logd('Email', email);
      await profileRepo.updateEmail(newEmail: email);
    } catch (error) {
      _errorMessage = 'Cập nhật thất bại: ${error.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateUsername({required String username}) async {
    if (_profile == null) return;

    _isLoading = true;

    try {
      logd('Username', username);
      await profileRepo.updateUsername(_profile!, username);
    } catch (error) {
      _errorMessage = 'Cập nhật thất bại: ${error.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> changeVisible(bool isVisible) async {
    try {
      await profileRepo.changeVisible(_profile!, isVisible);
    } catch (error) {
      _errorMessage = 'Cập nhật thất bại : ${error.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> changePassword(String email) async {
    _isLoading = true;
    try {
      await profileRepo.changePassword(newEmail: email);
    } catch (error) {
      _errorMessage = 'Cập nhật thất bại: ${error.toString()}';
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();
    try {
      await authRepo.logout();
      notifyListeners();
    } catch (error) {
      _errorMessage = 'Đăng xuất thất bại: ${error.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteAccount() async {
    if (_user == null) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await authRepo.deleteAccount(_user!);
    } catch (error) {
      _errorMessage = 'Xóa tài khoản thất bại: ${error.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> unblockUser(Relation relation) async {
    try {
      await relationRepo.unblockUser(relation.id);
    } catch (error) {
      _errorMessage = 'Mở chặn thất bại: ${error.toString()}';
      notifyListeners();
    }
  }

  // logic quản lý plugin
  Future<void> _loadPluginData() async {
    _isLoading = true;
    notifyListeners();
    try {
      _installedPlugins = await otherRepo.getInstalledPlugins();
      _availablePlugin = await otherRepo.getAvailablePlugins();
      _isLoading = false;
    } catch (error) {
      _errorMessage = 'Lỗi tải Tiện ích: ${error.toString()}';
      _isLoading = false;
    }
    notifyListeners();
  }

  Future<void> installPlugin(PluginModel plugin) async {
    _errorMessage = null;
    try {
      await otherRepo.installPlugin(plugin.id, plugin);
      await _loadPluginData();
    } catch (error) {
      _errorMessage = 'Cài đặt thất bại: ${error.toString()}';
      notifyListeners();
    }
  }

  Future<void> uninstallPlugin(String pluginId) async {
    _errorMessage = null;
    try {
      await otherRepo.uninstallPlugin(pluginId);
      //Sau khi gỡ cài đặt, tải lại danh sách
      await _loadPluginData();
    } catch (error) {
      _errorMessage = 'Gỡ cài đặt thất bại: ${error.toString()}';
      notifyListeners();
    }
  }

  //chức năng đánh giá ứng dụng
  void reviewApp(BuildContext context) async {
    final platform = Theme.of(context).platform;
    final success = await otherRepo.openStoreReview(platform);

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: const Text(
            'Chức năng đánh giá sẽ khả dụng sau khi ứng dụng được phát hành.',
          ),
        ),
      );
    }
  }

  //Báo cáo sự cố
  Future<void> submitBugReport({
    required String description,
    required String email,
  }) async {
    if (description.trim().isEmpty) {
      _errorMessage = 'Mô tả không được để trống.';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      print('Đang gửi : $description');
      await Future.delayed(const Duration(seconds: 2));
    } catch (error) {
      _errorMessage = 'Lỗi: ${error.toString()}';
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> clearError() async {
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _profileSubscription?.cancel();
    _blockedUsersSubscription?.cancel();
    super.dispose();
  }
}

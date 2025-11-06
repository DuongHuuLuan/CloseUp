import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/plugin.dart';
import 'package:locket_clone/app/domain/models/review.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';

class SettingsViewModel extends ChangeNotifier {
  final ProfileRepository repo;
  final Review? _appReview;

  StreamSubscription<ProfileItem?>? _profileSubscription;

  ProfileItem? _profile;
  ProfileItem? get profile => _profile;
  List<PluginModel> _installedPlugins = [];
  List<PluginModel> _availablePlugin = [];
  List<PluginModel> get installedPlugins => _installedPlugins;
  List<PluginModel> get availablePlugins => _availablePlugin;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool _isUpdating = false;
  bool get isUpdating => _isUpdating;

  SettingsViewModel(this.repo, this._appReview) {
    _watchProfile();
    _loadPluginData();
  }

  void _watchProfile() {
    _profileSubscription = repo.watchUserProfile().listen(
      (profileData) {
        _profile = profileData;
        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (error, stackTrace) {
        _profile = null;
        _isLoading = false;
        _isUpdating = false;
        _errorMessage = 'Lỗi tải Profile: ${error.toString()}';
        notifyListeners();
      },
    );
  }

  //cập nhật ảnh hồ sơ
  Future<void> updateProfilePicture(String imagePath) async {
    _isUpdating = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await repo.updateProfilePicture(imagePath);

      _isUpdating = false;
    } catch (error) {
      _errorMessage = 'Cập nhật ảnh thất bại: ${error.toString()}';
      _isUpdating = false;
      notifyListeners();
    }
  }

  Future<void> _loadPluginData() async {
    _isLoading = true;
    notifyListeners();
    try {
      _installedPlugins = await repo.getInstalledPlugins();
      _availablePlugin = await repo.getAvailablePlugins();
      _isLoading = false;
    } catch (error) {
      _errorMessage = 'Lỗi tải Tiện ích: ${error.toString()}';
      _isLoading = false;
    }
    notifyListeners();
  }

  Future<void> updateUserName({
    required String firstName,
    required String lastName,
  }) async {
    _isUpdating = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await repo.updateUserName(newFirstName: firstName, newLastName: lastName);
      _isUpdating = false;
      notifyListeners();
    } catch (error) {
      _errorMessage = 'Cập nhật thất bại: ${error.toString()}';
      _isUpdating = false;
      notifyListeners();
    }
  }

  // // logic quản lý plugin
  Future<void> installPlugin(PluginModel plugin) async {
    _errorMessage = null;
    try {
      await repo.installPlugin(plugin.id, plugin);
      await _loadPluginData();
    } catch (error) {
      _errorMessage = 'Cài đặt thất bại: ${error.toString()}';
      notifyListeners();
    }
  }

  Future<void> uninstallPlugin(String pluginId) async {
    _errorMessage = null;
    try {
      await repo.uninstallPlugin(pluginId);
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
    final success = await _appReview!.openStoreReview(platform);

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

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();
    try {
      await repo.logout();
      notifyListeners();
    } catch (error) {
      _errorMessage = 'Đăng xuất thất bại: ${error.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteAccount() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await repo.deleteAccount();
    } catch (error) {
      _errorMessage = 'Xóa tài khoản thất bại: ${error.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _profileSubscription?.cancel();
    super.dispose();
  }
}

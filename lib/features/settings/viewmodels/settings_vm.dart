import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locket_clone/features/settings/entities/profile.dart';
import 'package:locket_clone/features/settings/repositories/profile_repo.dart';

class SettingsViewModel extends ChangeNotifier {
  SettingsViewModel(this.repo) {
    _watchProfile();
  }

  final ProfileRepository repo;
  StreamSubscription<Profile>? _subscription;

  Profile? _profile;
  Profile? get profile => _profile;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool _isUpdating = false;
  bool get isUpdating => _isUpdating;

  void _watchProfile() {
    _subscription = repo.watchUserProfile().listen(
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

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

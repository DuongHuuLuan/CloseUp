import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/errors/exceptions.dart';
import 'package:locket_clone/app/data/repositories/auth_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/live_repo_impl.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/core/utils/dialog_utils.dart';
import 'package:locket_clone/app/router.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AuthStatus { unknown, unauthenticated, authenticated }

class AppManager extends ChangeNotifier {
  final AuthRepoImpl authRepo;
  final LiveRepoImpl liveRepo;

  AppManager(this.authRepo, this.liveRepo) {
    _loadThemeMode();
    _listenAuthStore();
    _startAutoRefresh();
    _authAtFirstTime();
  }

  AuthStatus _status = AuthStatus.unknown;
  AuthStatus get status => _status;

  String? _userId;
  String? get userId => _userId;

  void _onUserChanged(String? userId) {
    if (userId == _userId) return;
    _userId = userId;
    if (_userId == null) {
      _status = AuthStatus.unauthenticated;
      liveRepo.dispose();
    } else {
      _status = AuthStatus.authenticated;
      liveRepo.init();
    }
    notifyListeners();
  }

  void _authAtFirstTime() {
    logd('AppManager', 'Authenticating at first time');
    if (_status != AuthStatus.unknown) return;
    _status = AuthStatus.unauthenticated;
    final user = authRepo.getUserFromStore();
    _onUserChanged(user?.id);
  }

  void _listenAuthStore() {
    authRepo.subscribeAuthStore((user) {
      _onUserChanged(user?.id);
    });
  }

  void _startAutoRefresh() {
    authRepo.autoRefreshAuth(Duration(minutes: 5), (error) async {
      if (error is AuthException) {
        if (AppRouter.context != null) {
          await showErrorDialog(
            AppRouter.context!,
            title: error.title,
            message: error.message,
          );
        }
        authRepo.logout();
      }
    });
  }

  Future<bool> hasProfile() {
    return authRepo.hasProfile();
  }

  // Giao diện
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  Future<void> _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString('themeMode');

    if (value == 'light') {
      _themeMode = ThemeMode.light;
    } else if (value == 'dark') {
      _themeMode = ThemeMode.dark;
    } else {
      _themeMode = ThemeMode.system;
    }

    notifyListeners();
  }

  Future<void> toggleThemeMode() async {
    final prefs = await SharedPreferences.getInstance();

    if (_themeMode == ThemeMode.dark) {
      _themeMode = ThemeMode.light;
      await prefs.setString('themeMode', 'light');
    } else {
      _themeMode = ThemeMode.dark;
      await prefs.setString('themeMode', 'dark');
    }

    notifyListeners();
  }

  @override
  void dispose() {
    liveRepo.dispose();
    authRepo.dispose();
    super.dispose();
  }
}

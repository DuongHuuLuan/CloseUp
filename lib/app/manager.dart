import 'package:flutter/widgets.dart';
import 'package:locket_clone/app/core/errors/exceptions.dart';
import 'package:locket_clone/app/data/repositories/auth_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/live_repo_impl.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/core/utils/dialog_utils.dart';
import 'package:locket_clone/app/router.dart';

enum AuthStatus { unknown, unauthenticated, authenticated }

class AppManager extends ChangeNotifier {
  final AuthRepoImpl authRepo;
  final LiveRepoImpl liveRepo;

  AppManager(this.authRepo, this.liveRepo) {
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

  @override
  void dispose() {
    liveRepo.dispose();
    authRepo.dispose();
    super.dispose();
  }
}

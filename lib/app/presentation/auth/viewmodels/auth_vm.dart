// features/auth/presentation/viewmodels/auth_view_model.dart
import 'package:flutter/foundation.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/auth_repo.dart';
import 'package:pocketbase/pocketbase.dart';

enum AuthStatus { unknown, unauthenticated, authenticated }

class AuthViewModel extends ChangeNotifier {
  final AuthRepository repo;
  final PocketBase pb;
  AuthViewModel({required this.repo, required this.pb});

  AuthStatus _status = AuthStatus.unknown;
  AuthStatus get status => _status;

  Profile? _user;
  Profile? get user => _user;

  bool _loading = false;
  bool get loading => _loading;

  String? _error;
  String? get error => _error;

  Future<void> bootstrap() async {
    if (pb.authStore.isValid && pb.authStore.record != null) {
      try {
        await repo.refreshIfPossible();
        _user = await repo.me();
        _status = AuthStatus.authenticated;
      } catch (_) {
        _status = AuthStatus.unauthenticated;
      }
    } else {
      _status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

  Future<void> login(
    String email,
    String password, {
    required String deviceId,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final session = await repo.login(email, password, deviceId: deviceId);
      _user = session.user;
      _status = AuthStatus.authenticated;
    } catch (e) {
      _error = e.toString();
      _status = AuthStatus.unauthenticated;
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    await repo.logout();
    _user = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }
}

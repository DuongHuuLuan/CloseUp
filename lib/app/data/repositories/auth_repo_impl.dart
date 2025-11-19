import 'dart:async';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/domain/repositories/auth_repo.dart';
import 'package:pocketbase/pocketbase.dart';

class AuthRepoImpl implements AuthRepository {
  final LocalDataSource local;
  final RemoteDataSource remote;

  AuthRepoImpl(DataSource source)
    : local = source.local,
      remote = source.remote;

  Timer? _refreshTimer;
  Function(AuthStoreEvent)? _onAuthStoreChange;

  bool _isRefreshing = false;
  bool get isRefreshing => _isRefreshing;

  @override
  void subscribeAuthStore(void Function(User?) onAuthStoreChange) {
    _onAuthStoreChange = (event) {
      onAuthStoreChange(event.record?.toUser());
    };
    remote.authService.subscribeAuthStore((event) {
      _onAuthStoreChange?.call(event);
    });
  }

  @override
  void autoRefreshAuth(Duration interval, Function(Object) onError) {
    _refreshAuth(onError);
    _refreshTimer = Timer.periodic(interval, (timer) async {
      await _refreshAuth(onError);
    });
  }

  Future<void> _refreshAuth(Function(Object) onError) async {
    if (_isRefreshing) return;
    _isRefreshing = true;
    try {
      if (remote.authService.getUserFromStore() != null) {
        logd('AuthRepoImpl', 'Refreshing auth');
        await remote.authService.refreshAuth();
      }
    } catch (error) {
      onError(error);
    }
    _isRefreshing = false;
  }

  @override
  User? getUserFromStore() {
    return remote.authService.getUserFromStore()?.toUser();
  }

  @override
  Future<User> signup(String email, String password) {
    return remote.authService.signup(email, password).then((record) {
      return record.toUser();
    });
  }

  @override
  Future<User> login(String email, String password) {
    return remote.authService.login(email, password).then((record) {
      return record.toUser();
    });
  }

  @override
  Future<void> logout() async {
    await local.authService.clearUserData();
    remote.authService.clearAuthStore();
  }

  @override
  Future<void> changeEmail(User user, String newEmail) async {
    final userUpdate = user.copyWith(email: newEmail);
    await remote.authService.updateUser(user.id, userUpdate.toJson());
  }

  @override
  Future<void> changePassword(String email) async {
    await remote.authService.requestPasswordReset(email);
  }

  @override
  Future<void> deleteAccount(User user) async {
    final currentUser = remote.authService.getUserFromStore();
    if (currentUser != null) {
      await remote.authService.deleteUser(user.id);
      await logout();
    }
  }

  @override
  Future<bool> hasProfile() async {
    final user = getUserFromStore();
    if (user == null) return false;
    final hasProfileLocal = await local.profileService.hasProfile(user.id);
    if (hasProfileLocal) return true;
    final hasProfileRemote = await remote.profileService.hasProfile(user.id);
    return hasProfileRemote;
  }

  @override
  Future<void> createProfile(String firstName, String lastName) async {
    final user = getUserFromStore();
    if (user == null) return;

    final profile = Profile(
      id: user.id,
      profileId: '',
      username: user.email,
      firstName: firstName,
      lastName: lastName,
      visible: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return remote.profileService.createProfile(profile.toJson());
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    remote.authService.unsubscribeAuthStore(_onAuthStoreChange);
  }
}

import 'package:locket_clone/app/core/errors/exceptions.dart';
import 'package:locket_clone/app/core/helpers/internet_helper.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/service.dart';
import 'package:pocketbase/pocketbase.dart';

class PocketAuthService extends PocketService {
  PocketAuthService(super.pb);

  Future<RecordModel> signup(String email, String password) async {
    try {
      final record = await pb
          .collection(users)
          .create(
            body: {
              'email': email,
              'password': password,
              'passwordConfirm': password,
            },
          );
      return record;
    } catch (error) {
      if (error is ClientException) {
        if (error.statusCode == 0) {
          final isNetworkActive = await checkNetworkActive();
          final isNetworkAvailable = await checkNetworkAvailable();
          if (!isNetworkActive || !isNetworkAvailable) {
            throw NetworkException();
          } else {
            throw ConnectionException();
          }
        }

        if (error.statusCode >= 400 && error.statusCode < 500) {
          throw SignupException();
        }

        if (error.statusCode >= 500) {
          throw ServerException();
        }
      }
      throw UnknownException();
    }
  }

  Future<RecordModel> login(String email, String password) async {
    try {
      final authRecord = await pb
          .collection(users)
          .authWithPassword(email, password);
      return authRecord.record;
    } catch (error) {
      if (error is ClientException) {
        if (error.statusCode == 0) {
          final isNetworkActive = await checkNetworkActive();
          final isNetworkAvailable = await checkNetworkAvailable();
          if (!isNetworkActive || !isNetworkAvailable) {
            throw NetworkException();
          } else {
            throw ConnectionException();
          }
        }

        if (error.statusCode >= 400 && error.statusCode < 500) {
          throw LoginException();
        }

        if (error.statusCode >= 500) {
          throw ServerException();
        }
      }
      throw UnknownException();
    }
  }

  Future<void> refreshAuth() async {
    try {
      await pb.collection(users).authRefresh();
    } catch (error) {
      if (error is ClientException) {
        if (error.statusCode == 0) {
          final isNetworkActive = await checkNetworkActive();
          final isNetworkAvailable = await checkNetworkAvailable();
          if (!isNetworkActive || !isNetworkAvailable) {
            throw NetworkException();
          } else {
            throw ConnectionException();
          }
        }

        if (error.statusCode >= 400 && error.statusCode < 500) {
          throw AuthException();
        }

        if (error.statusCode >= 500) {
          throw ServerException();
        }
      }
      throw UnknownException();
    }
  }

  Future<void> updateUser(String userId, Map<String, dynamic> body) async {
    try {
      await pb.collection(users).update(userId, body: body);
    } catch (_) {}
  }

  Future<void> requestEmailChange(String newEmail) async {
    try {
      await pb.collection(users).requestEmailChange(newEmail);
    } catch (_) {}
  }

  Future<void> requestPasswordReset(String email) async {
    try {
      await pb.collection(users).requestPasswordReset(email);
    } catch (_) {}
  }

  Future<void> deleteUser(String userId) async {
    try {
      await pb.collection(users).delete(userId);
    } catch (_) {}
  }

  void subscribeAuthStore(Function(AuthStoreEvent)? onChange) {
    pb.authStore.onChange.listen((event) {
      onChange?.call(event);
    });
  }

  void unsubscribeAuthStore(Function(AuthStoreEvent)? onChange) {
    pb.authStore.onChange.listen((event) {
      onChange?.call(event);
    }).cancel();
  }

  RecordModel? getUserFromStore() {
    return pb.authStore.record;
  }

  void clearAuthStore() {
    pb.authStore.clear();
  }
}

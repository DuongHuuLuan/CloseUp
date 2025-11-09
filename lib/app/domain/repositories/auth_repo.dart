import 'package:locket_clone/app/domain/models/user.dart';

abstract class AuthRepository {
  void autoRefreshAuth(Duration interval, Function(Object) onError);
  void subscribeAuthStore(Function(User?) onAuthStoreChange);
  Future<User> signup(String email, String password);
  Future<User> login(String email, String password);
  Future<void> logout();
  User? getUserFromStore();
  Future<void> changeEmail(User user, String newEmail);
  Future<void> deleteAccount(User user);
  void dispose();
}

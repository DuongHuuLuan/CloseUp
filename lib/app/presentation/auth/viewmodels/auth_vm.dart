import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/domain/repositories/auth_repo.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository repo;

  AuthViewModel(this.repo);

  String? _error;
  String? get error => _error;

  Future<void> createProfile(String firstName, String lastName) {
    return repo.createProfile(firstName, lastName);
  }

  Future<User> signup(String email, String password) {
    return repo.signup(email, password);
  }

  Future<User> login(String email, String password) {
    return repo.login(email, password);
  }

  Future<void> logout() async {
    return repo.logout();
  }
}

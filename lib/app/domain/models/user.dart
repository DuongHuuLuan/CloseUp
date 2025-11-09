import 'package:locket_clone/app/domain/models/profile.dart';

class User {
  final Profile user;
  final String? email;
  final bool isLocketGold;
  final bool enableChain; // dùng cho trường hợp cài đặt người dùng

  User({
    required this.user,
    this.email,
    this.isLocketGold = true,
    this.enableChain = false,
  });

  User copyWith({
    Profile? user,
    String? email,
    bool? isLocketGold,
    bool? enableChain,
  }) {
    return User(
      user: user ?? this.user,
      email: email ?? this.email,
      isLocketGold: isLocketGold ?? this.isLocketGold,
      enableChain: enableChain ?? this.enableChain,
    );
  }

  @override
  String toString() {
    return 'Profile(user: ${user.firstName}, email: $email, isLocketGold: $isLocketGold, enableChain: $enableChain)';
  }
}

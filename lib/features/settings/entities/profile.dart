import 'package:locket_clone/features/auth/entities/user.dart';

class Profile {
  final User user;
  final String? email;
  final bool isLocketGold;
  final bool enableChain; // dùng cho trường hợp cài đặt người dùng

  Profile({
    required this.user,
    this.email = 'u0@gmail.com',
    this.isLocketGold = true,
    this.enableChain = false,
  });

  Profile copyWith({
    User? user,
    String? email,
    bool? isLocketGold,
    bool? enableChain,
  }) {
    return Profile(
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

class User {
  final String userId;
  final String username;
  final String firstName;
  final String lastName;
  final String? avatarUrl;

  User({
    required this.userId,
    required this.username,
    required this.firstName,
    required this.lastName,
    this.avatarUrl,
  });
}
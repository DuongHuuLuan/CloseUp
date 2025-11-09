class User {
  final String id;
  final String email;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isLocketGold;
  final bool enableChain;

  User({
    required this.id,
    required this.email,
    required this.createdAt,
    required this.updatedAt,
    this.isLocketGold = true,
    this.enableChain = false,
  });

  User copyWith({
    String? id,
    String? email,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isLocketGold,
    bool? enableChain,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isLocketGold: isLocketGold ?? this.isLocketGold,
      enableChain: enableChain ?? this.enableChain,
    );
  }
}

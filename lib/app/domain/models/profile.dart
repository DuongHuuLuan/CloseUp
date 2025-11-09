class Profile {
  final String id;
  final String profileId;
  final String username;
  final String firstName;
  final String lastName;
  final String? avatarUrl;
  final bool visible;
  final DateTime createdAt;
  final DateTime updatedAt;

  Profile({
    required this.id,
    required this.profileId,
    required this.username,
    required this.firstName,
    required this.lastName,
    this.avatarUrl,
    required this.visible,
    required this.createdAt,
    required this.updatedAt,
  });

  Profile copyWith({
    String? id,
    String? profileId,
    String? username,
    String? firstName,
    String? lastName,
    String? avatarUrl,
    bool? visible,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Profile(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      username: username ?? this.username,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      visible: visible ?? this.visible,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

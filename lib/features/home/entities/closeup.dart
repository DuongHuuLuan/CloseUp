import 'package:drift/drift.dart' show Value;
import 'package:locket_clone/core/database/app_database.dart';
import 'package:locket_clone/features/auth/entities/user.dart';

class CloseUp {
  final String id;
  final User poster;
  final String imageUrl;
  final String? caption;
  final DateTime createdAt;
  final DateTime? updatedAt;

  CloseUp({
    required this.id,
    required this.poster,
    required this.imageUrl,
    this.caption,
    DateTime? createdAt,
    this.updatedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory CloseUp.fromDb(CloseupData c, UserData u) {
    return CloseUp(
      id: c.id,
      poster: User(
        userId: u.id,
        username: u.username,
        firstName: u.firstName,
        lastName: u.lastName,
        avatarUrl: u.avatarUrl,
      ),
      imageUrl: c.imageUrl,
      caption: c.caption,
      createdAt: c.createdAt,
      updatedAt: c.updatedAt,
    );
  }

  CloseupsCompanion toCompanion() {
    return CloseupsCompanion.insert(
      id: id,
      posterId: poster.userId,
      imageUrl: imageUrl,
      caption: Value(caption),
      createdAt: createdAt,
      updatedAt: Value(updatedAt),
    );
  }
}

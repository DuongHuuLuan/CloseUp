import 'package:drift/drift.dart' show Value;
import 'package:locket_clone/core/database/app_database.dart';
import 'package:locket_clone/features/auth/entities/user.dart';

class Post {
  final String id;
  final User poster;
  final String imageUrl;
  final String? caption;
  final DateTime createdAt;
  final DateTime updatedAt;

  Post({
    required this.id,
    required this.poster,
    required this.imageUrl,
    this.caption,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Post.fromDb(PostData c, UserData u) {
    return Post(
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
      createdAt: DateTime.fromMillisecondsSinceEpoch(c.createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(c.updatedAt),
    );
  }

  PostsCompanion toCompanion() {
    return PostsCompanion.insert(
      id: id,
      posterId: poster.userId,
      imageUrl: imageUrl,
      caption: Value(caption),
      createdAt: createdAt.millisecondsSinceEpoch,
      updatedAt: updatedAt.millisecondsSinceEpoch,
    );
  }
}

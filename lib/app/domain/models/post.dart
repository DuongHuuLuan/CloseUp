class Post {
  final String id;
  final String posterId;
  final String imageUrl;
  final String? caption;
  final DateTime createdAt;
  final DateTime updatedAt;

  Post({
    required this.id,
    required this.posterId,
    required this.imageUrl,
    required this.caption,
    required this.createdAt,
    required this.updatedAt,
  });

  Post copyWith({
    String? id,
    String? posterId,
    String? imageUrl,
    String? caption,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Post(
      id: id ?? this.id,
      posterId: posterId ?? this.posterId,
      imageUrl: imageUrl ?? this.imageUrl,
      caption: caption ?? this.caption,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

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
}

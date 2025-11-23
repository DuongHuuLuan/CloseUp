import 'package:pocketbase/pocketbase.dart';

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

  factory Post.fromRecordModel(RecordModel record) {
    return Post(
      id: record.id,
      posterId: record.data['posterId'] as String,
      // Assuming 'imageUrl' is set on the record after fetching/updating
      // If not, you might need to reconstruct it using getPocketbaseImageUrl
      imageUrl: record.data['imageUrl'] as String,
      caption:
          record.data.containsKey('caption') &&
              (record.data['caption'] as String).isNotEmpty
          ? (record.data['caption'] as String)
          : null,
      createdAt: DateTime.parse(record.created),
      updatedAt: DateTime.parse(record.updated),
    );
  }

  Post copyWith({
    String? id,
    String? posterId,
    String? imageUrl,
    String? caption = '',
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Post(
      id: id ?? this.id,
      posterId: posterId ?? this.posterId,
      imageUrl: imageUrl ?? this.imageUrl,
      caption: (caption == null)
          ? caption
          : (caption.isNotEmpty ? caption : this.caption),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

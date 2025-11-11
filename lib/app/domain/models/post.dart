import 'package:pocketbase/pocketbase.dart';

class Post {
  final String? id; // sửa thành nullable
  final String posterId;
  final String imageUrl;
  final String? caption;
  final DateTime createdAt;
  final DateTime updatedAt;

  Post({
    this.id,
    required this.posterId,
    required this.imageUrl,
    this.caption,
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

  Map<String, dynamic> toMap() {
    return {
      'posterId': posterId,
      // Note: When sending to PocketBase, the field name for the image file is typically 'image' not 'imageUrl'.
      // The imageUrl property in the Post model is the full URL, not just the file name.
      // You might need to adjust this based on how you handle image files in your PocketBase schema.
      // If 'imageUrl' directly corresponds to a PocketBase text field, then it's fine.
      // If it's a file field, then 'image' should probably hold the file ID/name.
      'image': imageUrl,
      if (caption != null) 'caption': caption,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

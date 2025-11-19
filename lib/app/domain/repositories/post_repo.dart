import 'dart:io';

import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/profile.dart';

typedef PostSentItem = ({Post post, Profile profile, List<Share> shares});
typedef PostReceivedItem = ({Post post, Profile profile, Share share});

abstract class PostRepository {
  Future<Post> upsert(Post post, [File? file]);
  Future<void> insertShare(Share share);
  Stream<List<PostSentItem>> watchPostsSent();
  Future<List<PostSentItem>> getPostsSent();
  Stream<List<PostReceivedItem>> watchPostReceived();
  Future<List<PostReceivedItem>> getPostReceived();
  Future<void> replyPostReceived(
    String posterId,
    String shareId,
    String content,
  );
  Future<void> sendEmoji(Share share, String emoji);
  Future<void> deleteShare(
    String shareId,
  ); // For deleting a specific share (e.g., received post)
  Future<void> deleteMyPost(
    String postId,
  ); // For deleting a post owned by the user
}

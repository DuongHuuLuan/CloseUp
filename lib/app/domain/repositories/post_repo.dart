import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/profile.dart';

typedef PostSentItem = ({Post post, Profile profile, List<Share> shares});
typedef PostReceivedItem = ({Post post, Profile profile, Share share});

abstract class PostRepository {
  Future<void> upsert(Post post);
  Stream<List<PostSentItem>> watchPostsSent();
  Future<List<PostSentItem>> getPostsSent();
  Stream<List<PostReceivedItem>> watchPostReceived();
  Future<List<PostReceivedItem>> getPostReceived();
  Future<void> replyPostReceived(
    String posterId,
    String shareId,
    String content,
  );
}

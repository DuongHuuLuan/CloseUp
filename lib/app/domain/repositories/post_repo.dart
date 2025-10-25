import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/user.dart';

typedef PostSentItem = ({Post post, User user, List<Share> shares});
typedef PostReceivedItem = ({Post post, User user, Share share});

abstract class PostRepository {
  Future<void> upsert(Post post);
  Stream<List<PostSentItem>> watchPostsSent();
  Future<List<PostSentItem>> getPostsSent();
  Stream<List<PostReceivedItem>> watchPostReceived();
  Future<List<PostReceivedItem>> getPostReceived();
}

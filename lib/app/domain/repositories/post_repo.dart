import 'package:locket_clone/app/domain/models/post.dart';

abstract class PostRepository {
  Future<void> upsert(Post closeup);
  Stream<List<Post>> watchFeedOf(String userId);
}

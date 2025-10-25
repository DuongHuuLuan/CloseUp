import 'package:locket_clone/features/home/entities/post.dart';

abstract class PostRepository {
  Future<void> upsert(Post closeup);
  Stream<List<Post>> watchFeedOf(String userId);
}

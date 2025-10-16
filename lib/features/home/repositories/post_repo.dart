import 'dart:async';
import 'package:locket_clone/features/home/entities/post.dart';

abstract class PostRepository {
  Stream<List<Post>> watchPosts();
  Future<List<Post>> getPosts();
  void dispose();
}

class MockPostRepository implements PostRepository {
  final _ctrl = StreamController<List<Post>>.broadcast();

  final List<Post> _data = List.generate(
    5,
    (i) => Post(
      id: 'p$i',
      imagePath: 'assets/images/test.png',
      authorName: 'uia  $i',
      caption: 'iaaa $i',
    ),
  );

  MockPostRepository() {
    _ctrl.add(_data);
  }

  @override
  Stream<List<Post>> watchPosts() => _ctrl.stream;

  @override
  Future<List<Post>> getPosts() async => _data;

  @override
  void dispose() => _ctrl.close();
}

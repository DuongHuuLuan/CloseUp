import 'dart:io';

import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/profile.dart';

typedef PostSentItem = ({Post post, Profile profile, List<Share> shares});
typedef PostReceivedItem = ({Post post, Profile profile, Share share});

abstract class PostRepository {
  Future<void> createPost(String? caption, File? file, List<Profile> profiles);
  Stream<List<PostSentItem>> watchPostsSent();
  Future<List<PostSentItem>> getPostsSent();
  Stream<List<PostReceivedItem>> watchPostReceived();
  Future<List<PostReceivedItem>> getPostReceived();
  Future<void> deleteMyPost(String postId);
}

import 'package:locket_clone/app/domain/models/share.dart';

abstract class ShareRepository {
  Stream<List<Share>> watchSharesByPostId(String postId);
  Future<List<Share>> getSharesByPostId(String postId);
  Future<void> createShare(Share share);
  Future<void> deleteShare(String shareId);
  Future<void> sendEmoji(Share share, String emoji);
  Future<void> replyPostReceived(
    String posterId,
    String shareId,
    String content,
  );
}

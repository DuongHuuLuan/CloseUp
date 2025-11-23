import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/mappers.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/repositories/share_repo.dart';

class ShareRepoImpl extends ShareRepository {
  final LocalDataSource _local;
  final RemoteDataSource _remote;

  ShareRepoImpl(DataSource source)
    : _local = source.local,
      _remote = source.remote;

  String? get _userId => _remote.userId;

  @override
  Stream<List<Share>> watchSharesByPostId(String postId) {
    if (_userId == null) return Stream.value([]);

    return _local.shareService.watchSharesByPostId(postId).map((rows) {
      final shares = rows.map((r) => r.toShare()).toList();
      return shares;
    });
  }

  @override
  Future<List<Share>> getSharesByPostId(String postId) async {
    return watchSharesByPostId(postId).first;
  }

  @override
  Future<void> replyPostReceived(
    String posterId,
    String shareId,
    String content,
  ) {
    if (_userId == null) return Future.value();

    final replyMessage = Message(
      id: '',
      senderId: _userId!,
      receiverId: posterId,
      content: content,
      seen: false,
      emoji: null,
      shareId: shareId,
      available: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return _remote.messageService.createMessage(replyMessage.toJson());
  }

  @override
  Future<void> createShare(Share share) {
    if (_userId == null) return Future.value();
    return _remote.shareService.createShare(share.toJson());
  }

  @override
  Future<void> sendEmoji(Share share, String emoji) {
    if (_userId == null || share.receiverId != _userId) return Future.value();
    final shareUpdate = share.copyWith(emoji: emoji);
    return _remote.shareService.updateShare(share.id, shareUpdate.toJson());
  }

  @override
  Future<void> deleteShare(String shareId) async {
    if (_userId == null) throw Exception('User is not authenticated.');
    await _remote.shareService.deleteShare(shareId);
  }
}

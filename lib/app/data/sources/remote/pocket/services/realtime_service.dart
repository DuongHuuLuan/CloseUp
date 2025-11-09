import 'package:locket_clone/app/core/helpers/image_url_helper.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/service.dart';
import 'package:pocketbase/pocketbase.dart';

class PocketRealtimeService extends PocketService {
  PocketRealtimeService(super.pb);

  Future<void> subscribeRealtime(Function() onConnected) async {
    try {
      pb.realtime.subscribe('PB_CONNECT', (e) async {
        onConnected.call();
      });
    } catch (_) {}
  }

  Future<void> unsubscribeRealtime() async {
    try {
      pb.realtime.unsubscribe('PB_CONNECT');
    } catch (_) {}
  }

  Future<void> subscribeProfiles(
    Function(String?, RecordModel?) onChange,
  ) async {
    try {
      pb.collection(profiles).unsubscribe('*');
      pb.collection(profiles).subscribe('*', (e) async {
        final profile = e.record;
        if (profile == null) return;
        final avatarUrl = await getPocketbaseImageUrl(
          pb,
          profile,
          'avatar',
          withToken: true,
        );
        profile.set('avatarUrl', avatarUrl.isNotEmpty ? avatarUrl : null);
        onChange(e.action, profile);
      });
    } catch (_) {}
  }

  Future<void> unsubscribeProfiles() async {
    try {
      await pb.collection(profiles).unsubscribe('*');
    } catch (_) {}
  }

  Future<void> subscribeRelations(
    Function(String?, RecordModel?) onChange,
  ) async {
    try {
      pb.collection(relations).unsubscribe('*');
      pb.collection(relations).subscribe('*', (e) async {
        onChange(e.action, e.record);
      });
    } catch (_) {}
  }

  Future<void> unsubscribeRelations() async {
    try {
      await pb.collection(relations).unsubscribe('*');
    } catch (_) {}
  }

  Future<void> subscribePosts(Function(String?, RecordModel?) onChange) async {
    try {
      pb.collection(posts).unsubscribe('*');
      pb.collection(posts).subscribe('*', (e) async {
        final post = e.record;
        if (post == null) return;
        final imageUrl = await getPocketbaseImageUrl(
          pb,
          post,
          'image',
          withToken: true,
        );
        post.set('imageUrl', imageUrl.isNotEmpty ? imageUrl : null);
        onChange(e.action, post);
      });
    } catch (_) {}
  }

  Future<void> unsubscribePosts() async {
    try {
      await pb.collection(posts).unsubscribe('*');
    } catch (_) {}
  }

  Future<void> subscribeShares(Function(String?, RecordModel?) onChange) async {
    try {
      pb.collection(shares).unsubscribe('*');
      pb.collection(shares).subscribe('*', (e) async {
        onChange(e.action, e.record);
      });
    } catch (_) {}
  }

  Future<void> unsubscribeShares() async {
    try {
      await pb.collection(shares).unsubscribe('*');
    } catch (_) {}
  }

  Future<void> subscribeMessages(
    Function(String?, RecordModel?) onChange,
  ) async {
    try {
      pb.collection(messages).unsubscribe('*');
      pb.collection(messages).subscribe('*', (e) async {
        onChange(e.action, e.record);
      });
    } catch (_) {}
  }

  Future<void> unsubscribeMessages() async {
    try {
      await pb.collection(messages).unsubscribe('*');
    } catch (_) {}
  }
}

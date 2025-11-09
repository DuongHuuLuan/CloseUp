import 'package:locket_clone/app/core/helpers/image_url_helper.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/service.dart';
import 'package:pocketbase/pocketbase.dart';

class PocketPostService extends PocketService {
  PocketPostService(super.pb);

  Future<RecordModel?> getPost(String id) async {
    try {
      final record = await pb.collection(posts).getOne(id);
      final imageUrl = await getPocketbaseImageUrl(
        pb,
        record,
        'image',
        withToken: true,
      );
      record.set('imageUrl', imageUrl.isNotEmpty ? imageUrl : null);
      return record;
    } catch (_) {}
    return null;
  }

  Future<List<RecordModel>?> getPosts() async {
    try {
      final records = await pb.collection(posts).getFullList();
      for (final record in records) {
        final imageUrl = await getPocketbaseImageUrl(
          pb,
          record,
          'image',
          withToken: true,
        );
        record.set('imageUrl', imageUrl.isNotEmpty ? imageUrl : null);
      }
      return records;
    } catch (_) {}
    return null;
  }

  Future<void> createPost(Map<String, dynamic> body) async {
    try {
      await pb.collection(posts).create(body: body);
    } catch (_) {}
  }

  Future<void> updatePost(String id, Map<String, dynamic> body) async {
    try {
      await pb.collection(posts).update(id, body: body);
    } catch (_) {}
  }

  Future<void> deletePost(String id) async {
    try {
      await pb.collection(posts).delete(id);
    } catch (_) {}
  }
}

import 'package:locket_clone/app/data/sources/remote/pocket/base/service.dart';
import 'package:pocketbase/pocketbase.dart';

class PocketShareService extends PocketService {
  PocketShareService(super.pb);

  Future<void> createShare(Map<String, dynamic> body) async {
    try {
      await pb.collection(shares).create(body: body);
    } catch (_) {}
  }

  Future<RecordModel?> getShareById(String id) async {
    try {
      return await pb.collection(shares).getOne(id);
    } catch (_) {
      return null;
    }
  }

  Future<List<RecordModel>?> getShares() async {
    try {
      return await pb.collection(shares).getFullList();
    } catch (_) {}
    return null;
  }

  Future<void> updateShare(String id, Map<String, dynamic> body) async {
    try {
      await pb.collection(shares).update(id, body: body);
    } catch (_) {}
  }

  Future<void> deleteShare(String id) async {
    try {
      await pb.collection(shares).delete(id);
    } catch (_) {}
  }
}

import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/service.dart';
import 'package:pocketbase/pocketbase.dart';

class PocketMessageService extends PocketService {
  PocketMessageService(super.pb);

  Future<List<RecordModel>?> getMessages() async {
    try {
      return await pb.collection(messages).getFullList();
    } catch (_) {}
    return null;
  }

  Future<void> createMessage(Map<String, dynamic> body) async {
    try {
      await pb.collection(messages).create(body: body);
    } catch (_) {}
  }

  Future<void> deleteMessage(String messageId) async {
    try {
      await pb.collection(messages).delete(messageId);
    } catch (_) {}
  }

  Future<void> updateMessage(
    String messageId,
    Map<String, dynamic> body,
  ) async {
    try {
      await pb.collection(messages).update(messageId, body: body);
    } catch (_) {}
  }
}

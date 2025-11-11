import 'package:locket_clone/app/core/helpers/image_url_helper.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/service.dart';
import 'package:pocketbase/pocketbase.dart';

class PocketProfileService extends PocketService {
  PocketProfileService(super.pb);

  Future<RecordModel?> getProfile(String userId) async {
    try {
      final record = await pb
          .collection(profiles)
          .getFirstListItem('userId="$userId"');
      final avatarUrl = await getPocketbaseImageUrl(
        pb,
        record,
        'avatar',
        withToken: true,
      );
      record.set('avatarUrl', avatarUrl.isNotEmpty ? avatarUrl : null);
      return record;
    } catch (_) {}
    return null;
  }

  Future<List<RecordModel>?> getProfiles() async {
    try {
      final records = await pb.collection(profiles).getFullList();
      logd('PocketProfileService', 'Fetched profiles: ${records.length}');
      for (final record in records) {
        final avatarUrl = await getPocketbaseImageUrl(
          pb,
          record,
          'avatar',
          withToken: true,
        );
        record.set('avatarUrl', avatarUrl.isNotEmpty ? avatarUrl : null);
      }
      return records;
    } catch (_) {}
    return null;
  }

  Future<RecordModel?> searchProfile(String username) async {
    try {
      final result = await pb
          .collection(searchs)
          .getFirstListItem('username="$username"');
      final avatarUrl = await getPocketbaseImageUrl(
        pb,
        result,
        'avatar',
        withToken: true,
      );
      result.set('avatarUrl', avatarUrl.isNotEmpty ? avatarUrl : null);
      logd('PocketProfileService', 'Searched profile: $username');
      return result;
    } catch (_) {}
    return null;
  }

  Future<void> updateProfile(
    String profileId,
    Map<String, dynamic> body,
  ) async {
    try {
      await pb.collection(profiles).update(profileId, body: body);
    } catch (error) {
      throw Exception('Lỗi cập nhật PocketBase: $error');
    }
  }

  Future<RecordModel> updateAvatarProfile(
    String profileId,
    Map<String, dynamic> body,
  ) async {
    try {
      return await pb.collection(profiles).update(profileId, body: body);
    } catch (error) {
      throw Exception('Lỗi cập nhật PocketBase: $error');
    }
  }

  Future<bool> hasProfile(String userId) async {
    try {
      final profile = await pb
          .collection(profiles)
          .getFirstListItem('userId="$userId"');
      return profile.id.isNotEmpty;
    } catch (_) {}
    return false;
  }

  Future<void> createProfile(Map<String, dynamic> body) async {
    try {
      await pb.collection(profiles).create(body: body);
    } catch (_) {}
  }

  Future<void> deleteProfile(String profileId) async {
    try {
      await pb.collection(profiles).delete(profileId);
    } catch (_) {}
  }
}

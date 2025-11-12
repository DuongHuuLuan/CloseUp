import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:locket_clone/app/core/helpers/image_url_helper.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/service.dart';
import 'package:path/path.dart' as p;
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
    File imageFile,
    PocketBase pb,
  ) async {
    if (!await imageFile.exists()) throw Exception('File ảnh không tồn tại.');
    final extension = p.extension(imageFile.path).toLowerCase();
    if (!['.jpg', '.jpeg', '.png'].contains(extension)) {
      throw Exception(
        'Định dạng file không được hỗ trợ. Chỉ hỗ trợ JPG, JPEG, PNG.',
      );
    }
    if (pb.authStore.token.isEmpty) {
      throw Exception('Phiên xác thực không hợp lệ.');
    }

    print('[DEBUG] updateAvatarProfile: Token = ${pb.authStore.token}');
    try {
      final request = http.MultipartRequest(
        'PATCH',
        Uri.parse('${pb.baseUrl}/api/collections/profiles/records/$profileId'),
      );
      print("profileId: $profileId");
      request.files.add(
        await http.MultipartFile.fromPath('avatar', imageFile.path),
      );
      request.headers['Authorization'] = pb.authStore.token;
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        return RecordModel.fromJson(jsonDecode(responseBody));
      } else {
        switch (response.statusCode) {
          case 401:
            throw Exception('Không được xác thực. Vui lòng đăng nhập lại.');
          case 403:
            throw Exception('Không có quyền cập nhật hồ sơ.');
          case 404:
            throw Exception('Hồ sơ không tồn tại.');
          default:
            throw Exception(
              'Lỗi cập nhật ảnh: ${response.statusCode} - $responseBody',
            );
        }
      }
    } catch (error) {
      throw Exception('Lỗi cập nhật ảnh đại diện: ${error.toString()}');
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
      // print(body);
      await pb.collection(profiles).create(body: body);
    } catch (_) {}
  }

  Future<void> deleteProfile(String profileId) async {
    try {
      await pb.collection(profiles).delete(profileId);
    } catch (_) {}
  }
}

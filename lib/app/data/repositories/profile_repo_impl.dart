// ignore_for_file: curly_braces_in_flow_control_structures

import 'dart:io';

import 'package:locket_clone/app/core/helpers/image_cache_helper.dart';
import 'package:locket_clone/app/core/helpers/image_url_helper.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';
import 'package:path/path.dart' as p;

class ProfileRepoImpl implements ProfileRepository {
  final LocalDataSource _local;
  final RemoteDataSource _remote;

  ProfileRepoImpl(DataSource source)
    : _local = source.local,
      _remote = source.remote;

  String? get _userId => _remote.userId;

  @override
  Future<Profile?> getMyProfile() {
    if (_userId == null) return Future.value(null);
    return getProfile(_userId!);
  }

  @override
  Stream<Profile?> watchMyProfile() {
    if (_userId == null) return Stream.value(null);
    return watchProfile(_userId!);
  }

  @override
  Future<Profile?> getProfile(String partnerId) async {
    return watchProfile(partnerId).first;
  }

  @override
  Stream<Profile?> watchProfile(String partnerId) {
    return _local.profileService
        .watchProfile(partnerId)
        .map((profile) => profile?.toProfile());
  }

  @override
  Future<Profile> changeAvatar(Profile profile, String avatarPath) async {
    if (_userId == null) throw Exception('User ID không tồn tại.');
    final imageFile = File(avatarPath);
    if (!await imageFile.exists()) throw Exception('File ảnh không tồn tại.');
    final extension = p.extension(imageFile.path).toLowerCase();
    if (!['.jpg', '.jpeg', '.png'].contains(extension)) {
      throw Exception('Định dạng file không được hỗ trợ.');
    }
    const maxSize = 5 * 1024 * 1024; // 5MB
    if (await imageFile.length() > maxSize)
      throw Exception('Kích thước file vượt quá 5MB.');

    try {
      final updatedRecord = await _remote.profileService.updateAvatarProfile(
        profile.profileId,
        imageFile,
        _remote.pb,
      );
      final newAvatarUrl = await getPocketbaseImageUrl(
        _remote.pb,
        updatedRecord,
        'avatar',
        withToken: true,
      );
      final cachedAvatarPath = await cacheImageAndGetPath(newAvatarUrl);
      final baseProfile = await Profile.fromRecordModel(
        updatedRecord,
        _remote.pb,
      );
      final newProfile = baseProfile.copyWith(
        avatarUrl: cachedAvatarPath.isNotEmpty ? cachedAvatarPath : null,
      );
      await _local.profileService.upsertProfile(newProfile.toRow());
      return newProfile;
    } catch (error) {
      throw Exception('Lỗi khi cập nhật ảnh đại diện: ${error.toString()}');
    }
  }

  @override
  Future<void> updateName(
    Profile profile,
    String newFirstName,
    String newLastName,
  ) async {
    if (_userId == null) return;

    final profileUpdate = profile.copyWith(
      firstName: newFirstName,
      lastName: newLastName,
    );

    return _remote.profileService.updateProfile(
      profile.profileId,
      profileUpdate.toJson(),
    );
  }

  @override
  Future<void> updateEmail({required String newEmail}) async {
    if (_userId == null) return;
    return _remote.authService.requestEmailChange(newEmail);
  }

  @override
  Future<Profile?> searchProfiles(String username) async {
    if (_userId == null) return null;
    final remoteProfile = await _remote.profileService
        .searchProfile(username)
        .then((record) => record?.toProfile());
    return remoteProfile?.id != _userId ? remoteProfile : null;
  }

  @override
  Future<void> updateUsername(Profile profile, String newUsername) async {
    if (_userId == null) return;

    final profileUpdate = profile.copyWith(username: newUsername);

    return _remote.profileService.updateProfile(
      profileUpdate.profileId,
      profileUpdate.toJson(),
    );
  }

  @override
  Future<void> changeVisible(Profile profile, bool isVisible) async {
    if (_userId == null) return;

    final profileUpdate = profile.copyWith(visible: isVisible);

    await _remote.profileService.updateProfile(
      profileUpdate.profileId,
      profileUpdate.toJson(),
    );
  }

  @override
  Future<void> changePassword({required String newEmail}) async {
    await _remote.authService.requestPasswordReset(newEmail);
  }

  @override
  Future<void> deleteProfile(Profile profile) async {
    if (_userId == null) return;

    await _remote.profileService.deleteProfile(profile.profileId);
  }
}

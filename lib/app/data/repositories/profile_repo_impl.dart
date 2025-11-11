import 'dart:async';
import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';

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
        .map((profile) => profile?.toProfileModel());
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
      _userId!,
      profileUpdate.toJson(),
    );
  }

  @override
  Future<void> updateEmail({required String newEmail}) async {
    if (_userId == null) return;
    return _remote.authService.requestEmailChange(newEmail);
  }

  @override
  Future<void> changeAvatar(Profile profile, String avatarPath) async {
    // Upload avatar to remote storage and get the URL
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
  Future<void> changeVisible(Profile profile, bool isVisible) async {
    if (_userId == null) return;

    final profileUpdate = profile.copyWith(visible: isVisible);

    await _remote.profileService.updateProfile(
      profileUpdate.profileId,
      profileUpdate.toJson(),
    );
  }

  @override
  Future<void> deleteProfile(Profile profile) async {
    if (_userId == null) return;

    await _remote.profileService.deleteProfile(profile.profileId);
  }
}

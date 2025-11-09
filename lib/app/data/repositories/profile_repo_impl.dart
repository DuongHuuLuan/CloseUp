import 'package:flutter/services.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:locket_clone/app/data/sources/local/drift/services/profile_service.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/domain/models/log.dart';
import 'package:locket_clone/app/domain/models/plugin.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';
import 'dart:convert';

class ProfileRepoImpl implements ProfileRepository {
  final DriftProfileService _localService;
  final String _currentProfileId;

  ProfileRepoImpl(DriftBase drift, this._currentProfileId)
    : _localService = DriftProfileService(drift);

  // // GIẢ LẬP DỮ LIỆU PLUGIN (Thay thế bằng SharedPrefs/Pocketbase sau)
  final List<PluginModel> _localInstalledPlugins = [
    PluginModel(
      id: 'bg_remove_01',
      name: 'Background Remover',
      desc: 'Xóa background tự động',
      category: 'AI',
    ),
  ];
  final List<PluginModel> _availablePlugins = [
    PluginModel(
      id: 'retro_filter',
      name: 'Retro Filter',
      desc: 'Tạo màu film cổ điển',
      category: 'Filter',
    ),
    PluginModel(
      id: 'bg_remove_01',
      name: 'Background Remover',
      desc: 'Xóa background tự động',
      category: 'AI',
    ),
    PluginModel(
      id: 'ai_sticker',
      name: 'AI Sticker',
      desc: 'Tạo sticker từ ảnh',
      category: 'AI',
    ),
  ];

  @override
  Stream<ProfileItem?> watchUserProfile() {
    return _localService
        .watchById(_currentProfileId)
        .map(
          (user) => user == null
              ? null
              : (
                  user: user.toDomain(),
                  email: null,
                  isLocketGold: false,
                  enableChain: false,
                ),
        );
  }

  //Cập nhật ảnh profile
  Future<void> updateProfilePicture(String imagePath) async {
    await Future.delayed(const Duration(seconds: 1));

    const String newPhotoUrl = '';

    // cần thêm hàm updatePhotoUrl vào LocalProfileService
    // await _localService.updatePhotoUrl(
    //   id: _currentProfileId,
    //   newPhotoUrl: newPhotoUrl,
    // );
  }

  //profile
  @override
  Future<int> updateUserName({
    required String newFirstName,
    required String newLastName,
  }) async {
    return _localService.updateName(
      id: _currentProfileId,
      newFirstName: newFirstName,
      newLastName: newLastName,
    );
  }

  @override
  Future<void> updateEmail({required String newEmail}) async {
    // Logic cập nhật Email
  }

  @override
  Future<void> updateChainSetting({required bool enable}) async {
    // Logic cập nhật Chain Setting
  }

  @override
  Future<void> logout() async {
    // Logic Logout
  }

  @override
  Future<int> deleteAccount() async {
    final result = _localService.deleteById(_currentProfileId);
    return result;
  }

  //plugins
  @override
  Future<List<PluginModel>> getInstalledPlugins() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_localInstalledPlugins);
  }

  @override
  Future<List<PluginModel>> getAvailablePlugins() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return List.from(_availablePlugins);
  }

  @override
  Future<void> installPlugin(String pluginId, PluginModel plugin) async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (!_localInstalledPlugins.any((element) => element.id == pluginId)) {
      _localInstalledPlugins.add(plugin);
    }
  }

  @override
  Future<void> uninstallPlugin(String pluginId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _localInstalledPlugins.removeWhere((element) => element.id == pluginId);
  }

  // logic hiển thị phiên bản cập nhật
  static const String _indexAssetPath = 'assets/logs/index.json';
  static const String _logsDirPath = 'assets/logs/';
  @override
  Future<List<Log>> loadLogs() async {
    final List<Log> allLogs = [];

    try {
      final String indexContent = await rootBundle.loadString(_indexAssetPath);
      final List<dynamic> indexList = json.decode(indexContent);

      for (var item in indexList) {
        final filename = item['filename'] as String;
        final version = item['version'] as String;

        try {
          final String fileContent = await rootBundle.loadString(
            '$_logsDirPath$filename',
          );

          final log = _parseSingleFile(version, fileContent);
          allLogs.add(log);
        } catch (error) {
          print('Lỗi khi tải file log $filename: $error');
        }
      }
    } catch (error) {
      print('Lỗi khi tải file index $_indexAssetPath: $error');
    }
    allLogs.sort((a, b) => b.version.compareTo(a.version));
    return allLogs;
  }

  Log _parseSingleFile(String version, String content) {
    final lines = content
        .split('\n')
        .map((e) => e.trim())
        .where((element) => element.isNotEmpty)
        .toList();

    if (lines.isEmpty) {
      return Log(
        version: version,
        date: 'Unknow',
        changes: ['Không có nội dung.'],
      );
    }
    final String date = lines[0];
    final List<String> changes = lines
        .sublist(1)
        .map((e) => e.startsWith('_') ? e.substring(1).trim() : e)
        .toList();

    return Log(version: version, date: date, changes: changes);
  }
}

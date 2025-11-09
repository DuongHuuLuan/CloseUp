import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/domain/models/log.dart';
import 'package:locket_clone/app/domain/models/plugin.dart';
import 'package:locket_clone/app/domain/repositories/other_repo.dart';
import 'package:url_launcher/url_launcher.dart';

class OtherRepoImpl implements OtherRepository {
  OtherRepoImpl(DataSource source);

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

  final bool isAppPublished = true;

  static const String _androidAppId = 'com.locket.Locket';
  static const String _iosAppId = '';

  // App store review
  @override
  Future<bool> openStoreReview(TargetPlatform platform) async {
    if (!isAppPublished) {
      // Trả về false nếu chưa public để ViewModel hiển thị thông báo
      return false;
    }

    final Uri url;

    if (platform == TargetPlatform.android) {
      url = Uri.parse('market://details?id=$_androidAppId');
    } else if (platform == TargetPlatform.iOS) {
      url = Uri.parse('https://apps.apple.com/app/id$_iosAppId');
    } else {
      return false;
    }

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
      return true;
    } else {
      return false;
    }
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

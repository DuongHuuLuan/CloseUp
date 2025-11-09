import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/log.dart';
import 'package:locket_clone/app/domain/models/plugin.dart';

abstract class OtherRepository {
  Future<bool> openStoreReview(TargetPlatform platform);
  Future<List<PluginModel>> getInstalledPlugins();
  Future<List<PluginModel>> getAvailablePlugins();
  Future<void> installPlugin(String pluginId, PluginModel plugin);
  Future<void> uninstallPlugin(String pluginId);
  Future<List<Log>> loadLogs();
}

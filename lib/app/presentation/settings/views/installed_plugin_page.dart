import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/presentation/settings/views/widgets/installed_plugin_tile.dart';

class InstalledPluginsPage extends StatelessWidget {
  const InstalledPluginsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettingsViewModel>();
    final installedPlugins = vm.installedPlugins;
    final color = AppThemes.colors(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tiện ích đã cài đặt',
          style: AppFonts.style.headline.primary(context).bold(),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: color.onSurfaceVariant),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.go('/plugin');
            },
            icon: Icon(Icons.add, color: color.onSurfaceVariant),
          ),
        ],
      ),
      body: installedPlugins.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.widgets_outlined, size: 60, color: color.outline),
                  const SizedBox(height: 16),
                  Text(
                    'Bạn chưa cài đặt tiện ích nào',
                    style: AppFonts.style.bodyLarge.normal(context),
                  ),
                  TextButton(
                    onPressed: () => context.goNamed('explore'),
                    child: const Text('Thêm tiện ích ngay'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(4),
              itemCount: installedPlugins.length,
              itemBuilder: (context, index) {
                final plugin = installedPlugins[index];
                return InstalledPluginTile(plugin: plugin);
              },
            ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/domain/models/plugin.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';

class InstalledPluginTile extends StatelessWidget {
  final PluginModel plugin;
  const InstalledPluginTile({super.key, required this.plugin});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<SettingsViewModel>();

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(plugin.category[0]),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plugin.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: AppFonts.size.md,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    plugin.desc,
                    style: TextStyle(fontSize: AppFonts.size.sm),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Nút Gỡ cài đặt
            TextButton(
              onPressed: () {
                vm.uninstallPlugin(plugin.id); // Gọi ViewModel để Gỡ cài đặt
              },
              child: const Text(
                'Gỡ cài đặt',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

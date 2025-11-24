// ignore_for_file: use_build_context_synchronously, control_flow_in_finally

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';

// class CustomButton extends StatelessWidget {
//   final double btnWidth;
//   final double btnHeight;
//   final String label;
//   final VoidCallback? onPressed;
//   final Color btnColor;
//   final Color labelColor;
//   final double radius;
//   final bool isLoading;

//   const CustomButton({
//     super.key,
//     required this.btnWidth,
//     required this.btnHeight,
//     required this.label,
//     this.onPressed,
//     required this.btnColor,
//     required this.labelColor,
//     this.radius = 8.0,
//     this.isLoading = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final bool isDisabled = onPressed == null || isLoading;
//     final Color buttonBackgroundColor = isDisabled
//         ? Theme.of(context).disabledColor
//         : btnColor;
//     final Color buttonLabelColor = isDisabled && onPressed == null
//         ? Colors.white
//         : labelColor;

//     return SizedBox(
//       width: btnWidth,
//       height: btnHeight,
//       child: ElevatedButton(
//         onPressed: isDisabled ? null : onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: buttonBackgroundColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(radius),
//           ),
//           padding: EdgeInsets.zero,
//           elevation: 0,
//         ),
//         child: isLoading
//             ? SizedBox(
//                 width: 20,
//                 height: 20,
//                 child: CircularProgressIndicator(
//                   strokeWidth: 2,
//                   color: buttonLabelColor,
//                 ),
//               )
//             : Text(
//                 label,
//                 style: TextStyle(
//                   color: buttonLabelColor,
//                   fontWeight: FontWeight.bold,
//                   fontSize: AppFonts.size.sm,
//                 ),
//               ),
//       ),
//     );
//   }
// }

class PluginPage extends StatefulWidget {
  const PluginPage({super.key});

  @override
  State<PluginPage> createState() => _PluginPageState();
}

class _PluginPageState extends State<PluginPage> {
  String _searchQuery = '';
  String _selectedCategory = 'Tất cả';
  final Set<String> _installing = {};

  @override
  Widget build(BuildContext context) {
    // Chỉ lắng nghe danh sách plugin và danh sách đã cài để tránh rebuild toàn bộ
    final availablePlugins = context.select(
      (SettingsViewModel vm) => vm.availablePlugins,
    );
    final installedPluginIds = context.select(
      (SettingsViewModel vm) => vm.installedPlugins.map((p) => p.id).toSet(),
    );
    // Dùng read khi chỉ cần gọi method (không muốn rebuild khi vm thay đổi)
    final vm = context.read<SettingsViewModel>();
    final color = AppThemes.colors(context);

    // Lấy danh sách các categories, sort để thứ tự cố định
    final categoriesSet = availablePlugins.map((p) => p.category).toSet();
    final categories = ['Tất cả', ...categoriesSet.toList()..sort()];

    // Lọc danh sách plugin theo search + category
    final filteredPlugins = availablePlugins.where((plugin) {
      final matchesSearch = plugin.name.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      final matchesCategory =
          _selectedCategory == 'Tất cả' || plugin.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Thêm tiện ích'),
        leading: IconButton(
          icon: Icon(Icons.close, color: color.onSurfaceVariant),
          onPressed: () {
            if (GoRouter.of(context).canPop()) {
              context.pop();
            } else {
              // chuyển về setting
              context.go('/setting');
            }
          },
        ),
      ),
      body: Column(
        children: [
          // Thanh tìm kiếm
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Tìm kiếm tiện ích...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: color.onSurfaceVariant.withOpacity(0.3),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 20,
                ),
              ),
            ),
          ),

          // Thanh lọc Category
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = category == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    selectedColor: color.primary,
                    backgroundColor: color.onSurfaceVariant.withOpacity(0.2),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : color.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // Danh sách Plugin
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: filteredPlugins.length,
              separatorBuilder: (context, index) =>
                  const Divider(height: 1, indent: 60, endIndent: 12),
              itemBuilder: (context, index) {
                final plugin = filteredPlugins[index];
                final isInstalled = installedPluginIds.contains(plugin.id);
                final isInstalling = _installing.contains(plugin.id);

                return ListTile(
                  leading: Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: color.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.extension, color: color.primary),
                  ),
                  title: Text(
                    plugin.name,
                    style: AppFonts.style.bodyLarge.normal(context).bold(),
                  ),
                  subtitle: Text(
                    plugin.desc,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: CustomButton(
                    btnWidth: 90,
                    btnHeight: 35,
                    label: isInstalled
                        ? 'Đã cài đặt'
                        : (isInstalling ? 'Đang cài...' : 'Cài đặt'),
                    // isLoading: isInstalling,
                    onPressed: (isInstalled || isInstalling)
                        ? null
                        : () async {
                            setState(() => _installing.add(plugin.id));
                            try {
                              await vm.installPlugin(plugin);
                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Đã cài đặt ${plugin.name} thành công!',
                                  ),
                                ),
                              );
                            } catch (e) {
                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Cài đặt thất bại: ${e.toString()}',
                                  ),
                                ),
                              );
                            } finally {
                              if (!mounted) return;
                              setState(() => _installing.remove(plugin.id));
                            }
                          },
                    btnColor: isInstalled
                        ? color.onSurfaceVariant
                        : color.primary,
                    labelColor: isInstalled ? color.onSurface : Colors.white,
                    radius: 20,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

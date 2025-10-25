import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/colors.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  String selectedCategory = 'Tất cả';
  String searchQuery = '';
  final categories = ['Tất cả', 'Filter', 'AI', 'Sticker', 'Effect'];

  final plugins = [
    {
      'name': 'Retro Filter',
      'desc': 'Tạo màu film cổ điển',
      'category': 'Filter',
    },
    {
      'name': 'Background Remover',
      'desc': 'Xóa background tự động',
      'category': 'AI',
    },
    {
      'name': 'Sticker Pack 1',
      'desc': 'Bộ stick vui nhộn',
      'category': 'Sticker',
    },
    {
      'name': 'Sketch Effect',
      'desc': 'Biển ảnh thành phác thảo bút chì',
      'category': 'Effect',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = plugins.where((element) {
      final matchesCategory =
          selectedCategory == 'Tất cả' ||
          element['category'] == selectedCategory;
      final matchessSearch =
          searchQuery.isEmpty ||
          element['name']!.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchessSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Tìm plugin...',
                      prefixIcon: Icon(Icons.search),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        // borderSide: BorderSide.none,
                      ),
                      filled: true,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 10,
                      ),
                      suffixIcon: Icon(Icons.close),
                    ),
                    onChanged: (value) {
                      searchQuery = value;
                    },
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: selectedCategory,
                  items: categories
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCategory = value ?? 'Tất cả';
                    });
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                final plugin = filtered[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),

                    child: Row(
                      children: [
                        CustomAvatar(
                          context: context,
                          name: plugin['name']!,
                          activated: true,
                          diameter: 50,
                          statusThick: 2,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                plugin['name']!,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: AppFonts.size.md,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                plugin['desc']!,
                                style: TextStyle(fontSize: AppFonts.size.sm),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        CustomButton(
                          btnWidth: 80,
                          btnHeight: 35,
                          label: 'Cài đặt',
                          onPressed: () {},
                          btnColor: AppColors.primary,
                          labelColor: AppThemes.colors(context).onPrimary,
                          radius: 20,
                        ),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return const Divider(height: 0, thickness: 0);
              },
              itemCount: filtered.length,
            ),
          ),
        ],
      ),
    );
  }
}

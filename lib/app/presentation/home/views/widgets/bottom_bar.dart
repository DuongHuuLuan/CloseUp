import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/presentation/home/views/helper/page_controller_provider.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:provider/provider.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      // Bỏ const và sửa lại
      bottom: 30,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          CustomButton(
            icon: Icons.grid_view,
            iconSize: 28,
            onPressed: () {
              context.push('/history');
            },
            btnWidth: 70,
            btnHeight: 70,
            radius: 35,
          ),
          CustomButton(
            icon: Icons.camera_alt,
            iconSize: 28,
            onPressed: () {
              final pageController = context.read<PageControllerProvider>();

              pageController.goToPage(0);
            },
            btnWidth: 70,
            btnHeight: 70,
            radius: 35,
          ),
          CustomButton(
            icon: Icons.more_horiz,
            iconSize: 28,
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                builder: (ctx) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: const Icon(Icons.share),
                          title: const Text('Chia sẻ'),
                          onTap: () => Navigator.of(ctx).pop(),
                        ),
                        ListTile(
                          leading: const Icon(Icons.save_alt),
                          title: const Text('Lưu ảnh'),
                          onTap: () => Navigator.of(ctx).pop(),
                        ),
                        ListTile(
                          leading: const Icon(Icons.close),
                          title: const Text('Hủy'),
                          onTap: () => Navigator.of(ctx).pop(),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            btnWidth: 70,
            btnHeight: 70,
            radius: 35,
          ),
        ],
      ),
    );
  }
}

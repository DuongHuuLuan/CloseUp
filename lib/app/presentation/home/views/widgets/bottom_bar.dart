import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/presentation/home/viewmodels/home_vm.dart';
import 'package:locket_clone/app/presentation/home/views/helper/page_controller_provider.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:provider/provider.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    final buttons = [
      CustomButton(
        icon: Icons.grid_view,
        iconSize: 28,
        onPressed: () {
          context.pushNamed(
            'history',
            extra: Provider.of<HomeViewModel>(context, listen: false),
          );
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
            builder: (ctx) => Padding(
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
            ),
          );
        },
        btnWidth: 70,
        btnHeight: 70,
        radius: 35,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isPortrait =
            MediaQuery.of(context).orientation == Orientation.portrait;
        final spacing = isPortrait
            ? 35.0
            : 20.0; // khoảng cách khi ngang ít hơn

        return Padding(
          padding: EdgeInsets.only(
            top: 8.0,
            left: isPortrait ? 0 : 16.0,
            bottom: 15,
          ),
          child: Row(
            mainAxisAlignment: isPortrait
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              for (int i = 0; i < buttons.length; i++) ...[
                buttons[i],
                if (i != buttons.length - 1) SizedBox(width: spacing),
              ],
            ],
          ),
        );
      },
    );
  }
}

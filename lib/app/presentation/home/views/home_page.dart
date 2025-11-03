import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/presentation/home/viewmodels/home_vm.dart';
import 'package:locket_clone/app/presentation/home/views/helper/camera_provider.dart';
import 'package:locket_clone/app/presentation/home/views/helper/page_controller_provider.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/post_card.dart';
import 'package:locket_clone/app/presentation/shared/camera_card.dart';
import 'package:provider/provider.dart';
import '../../shared/custom_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();
    final pageControllerProvider = context.watch<PageControllerProvider>();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomButton(
              btnHeight: 40,
              btnWidth: 40,
              radius: 20,
              icon: Icons.person,
              iconSize: 24,
              onPressed: () => context.push('/setting'),
            ),
            CustomButton(
              btnHeight: 40,
              btnWidth: 120,
              radius: 20,
              label: "x Friends",
              icon: Icons.people,
              iconSize: 24,
              onPressed: () => context.push('/friend'),
            ),
            CustomButton(
              btnHeight: 40,
              btnWidth: 40,
              radius: 20,
              icon: Icons.message,
              iconSize: 24,
              onPressed: () => context.push('/chat'),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : PageView.builder(
              controller: pageControllerProvider.pageController,
              scrollDirection: Axis.vertical,
              itemCount: vm.receivedPosts.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) return const Home();
                final post = vm.receivedPosts[index - 1];
                return PostCard(
                  parentController: pageControllerProvider.pageController,
                  postItem: post,
                );
              },
            ),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;

    return Center(
      child: orientation == Orientation.portrait
          ? _buildPortraitLayout(context)
          : _buildLandscapeLayout(context),
    );
  }
}

Widget _buildPortraitLayout(BuildContext context) {
  final size = MediaQuery.of(context).size;
  final double width = size.width * 0.9; // chiếm 85% chiều ngang
  final double height = width; // vuông

  return Column(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      const Spacer(),
      Center(
        child: Column(
          children: [
            CameraCard(height: height, width: width, borderRadius: 40),
            const SizedBox(height: 30),
            _buildCameraButtons(context),
          ],
        ),
      ),
      const Spacer(),
      _buildBottomRow(),
      const SizedBox(height: 10),
    ],
  );
}

Widget _buildLandscapeLayout(BuildContext context) {
  final size = MediaQuery.of(context).size;
  final double height = size.height * 0.9;
  final double width = height; // vẫn vuông

  return Padding(
    padding: const EdgeInsets.only(left: 50, right: 20, bottom: 20),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // cụm nút bên trái
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [_buildCameraButtons(context), const SizedBox(height: 20)],
        ),

        // CameraCard to bên phải
        CameraCard(height: height, width: width, borderRadius: 30),
        _buildBottomRow(),
        SizedBox(),
      ],
    ),
  );
}

Widget _buildCameraButtons(BuildContext context) {
  final orientation = MediaQuery.of(context).orientation;
  final isPortrait = orientation == Orientation.portrait;
  final provider = context.watch<CameraProvider>();
  final buttons = [
    CustomButton(
      icon: provider.isFlashOn ? Icons.flash_on : Icons.flash_off,
      iconSize: 28,
      onPressed: () {
        provider.toggleFlash();
      },
      btnWidth: 70,
      btnHeight: 70,
      radius: 25,
    ),
    SizedBox(height: 5, width: 5),
    CustomButton(
      icon: Icons.camera_alt,
      iconSize: 28,
      onPressed: () async {
        final provider = context.read<CameraProvider>();

        final file = await provider.takePicture();
        if (file != null && context.mounted) {
          if (provider.isFlashOn == true) {
            provider.toggleFlash();
          }
          ;
          context.push('/edit_photo', extra: file.path);
        }
      },
      btnWidth: 70,
      btnHeight: 70,
      radius: 35,
    ),
    SizedBox(height: 5, width: 5),
    CustomButton(
      icon: Icons.flip_camera_android,
      iconSize: 28,
      onPressed: () async => await context.read<CameraProvider>().flipCamera(),
      btnWidth: 70,
      btnHeight: 70,
      radius: 25,
    ),
  ];

  if (isPortrait) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: buttons,
    );
  } else {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: buttons,
    );
  }
}

Widget _buildBottomRow() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      CustomButton(label: 'x', btnWidth: 30, btnHeight: 30, onPressed: () {}),
      const SizedBox(width: 7),
      const Text('History'),
    ],
  );
}

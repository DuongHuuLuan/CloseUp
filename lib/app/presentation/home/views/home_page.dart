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
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //camera
          CameraCard(height: 300, width: 300, borderRadius: 30),

          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomButton(
                  icon: Icons.flash_on,
                  iconSize: 28,
                  onPressed: () {},
                  btnWidth: 70,
                  btnHeight: 70,
                  radius: 35,
                ),
                CustomButton(
                  icon: Icons.camera_alt,
                  iconSize: 28,
                  onPressed: () async {
                    final provider = context.read<CameraProvider>();
                    final file = await provider.takePicture();

                    if (file != null) {
                      if (!context.mounted) return; // tránh lỗi async

                      context.push('/edit_photo', extra: file.path);
                    } else {}
                  },
                  btnWidth: 70,
                  btnHeight: 70,
                  radius: 35,
                ),

                CustomButton(
                  icon: Icons.flip_camera_android,
                  iconSize: 28,
                  onPressed: () async {
                    final provider = context.read<CameraProvider>();
                    await provider.flipCamera();
                  },
                  btnWidth: 70,
                  btnHeight: 70,
                  radius: 35,
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                label: 'x',
                btnWidth: 30,
                btnHeight: 30,
                onPressed: () {},
              ),
              const SizedBox(width: 7),
              const Text('History'),
            ],
          ),
          ElevatedButton(
            onPressed: () => context.push('/edit_photo'),
            child: const Text('Edit photo test'),
          ),
          ElevatedButton(
            onPressed: () => context.push('/about_us'),
            child: const Text('About us test'),
          ),
          ElevatedButton(
            onPressed: () => context.push('/faq'),
            child: const Text('FAQ test'),
          ),
          ElevatedButton(
            onPressed: () {
              context.push('/explore');
            },
            child: const Text('Khám phá'),
          ),
        ],
      ),
    );
  }
}

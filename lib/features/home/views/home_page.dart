import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/core/styles/colors.dart';
import 'package:locket_clone/features/home/repositories/closeup_repo.dart';
import 'package:locket_clone/features/home/viewmodels/closeup_vm.dart';
import 'package:locket_clone/features/home/views/widgets/closeup_card.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_photo_card.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final vm = PostViewModel(MockCloseUpRepository());
        vm.load();
        return vm;
      },
      builder: (context, _) {
        final vm = context.watch<PostViewModel>();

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
                  controller: _pageController,
                  scrollDirection: Axis.vertical,
                  itemCount: vm.posts.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) return const Home();
                    final post = vm.posts[index - 1];
                    return CloseUpCard(
                      parentController: _pageController,
                      post: post,
                    );
                  },
                ),
        );
      },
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
          CustomPhotoCard(
            imagePath: 'assets/images/test.png',
            height: 300,
            width: 300,
            borderRadius: 30,
            overlay: CustomButton(
              label: 'Tung tung tung sahurrrr',
              icon: Icons.agriculture,
              btnWidth: 200,
              btnHeight: 30,
              btnColor: AppColors.secondary,
              onPressed: () {},
            ),
          ),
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
                  onPressed: () {},
                  btnWidth: 70,
                  btnHeight: 70,
                  radius: 35,
                ),
                CustomButton(
                  icon: Icons.flip_camera_android,
                  iconSize: 28,
                  onPressed: () {},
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

// home_page.dart
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/presentation/friends/viewmodels/friend_vm.dart';
import 'package:locket_clone/app/presentation/home/viewmodels/home_vm.dart';
import 'package:locket_clone/app/presentation/home/views/helper/camera_provider.dart';
import 'package:locket_clone/app/presentation/home/views/helper/new_posts_notifier.dart';
import 'package:locket_clone/app/presentation/home/views/helper/page_controller_provider.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/post_card.dart';
import 'package:locket_clone/app/presentation/shared/camera_card.dart';
import 'package:provider/provider.dart';
import '../../shared/custom_button.dart';

// Record types
typedef PostSentItem = ({Post post, User user, List<Share> shares});
typedef PostReceivedItem = ({Post post, User user, Share share});

// ==================== HOME (CAMERA PAGE) ====================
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

  Widget _buildPortraitLayout(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double width = size.width * 0.9;
    final double height = width;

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
        _buildBottomRow(context),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildLandscapeLayout(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double height = size.height * 0.9;
    final double width = height;

    return Padding(
      padding: const EdgeInsets.only(left: 50, right: 20, bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCameraButtons(context),
              const SizedBox(height: 20),
            ],
          ),
          CameraCard(height: height, width: width, borderRadius: 30),
          _buildBottomRow(context),
          const SizedBox(),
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
        onPressed: () => provider.toggleFlash(),
        btnWidth: 70,
        btnHeight: 70,
        radius: 25,
      ),
      const SizedBox(height: 5, width: 5),
      CustomButton(
        icon: Icons.camera_alt,
        iconSize: 28,
        onPressed: () async {
          final provider = context.read<CameraProvider>();
          final file = await provider.takePicture();
          if (file != null && context.mounted) {
            if (provider.isFlashOn) provider.toggleFlash();
            context.push('/edit_photo', extra: file.path);
          }
        },
        btnWidth: 70,
        btnHeight: 70,
        radius: 35,
      ),
      const SizedBox(height: 5, width: 5),
      CustomButton(
        icon: Icons.flip_camera_android,
        iconSize: 28,
        onPressed: () => context.read<CameraProvider>().flipCamera(),
        btnWidth: 70,
        btnHeight: 70,
        radius: 25,
      ),
    ];

    return isPortrait
        ? Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: buttons,
          )
        : Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: buttons,
          );
  }

  Widget _buildBottomRow(BuildContext context) {
    final newPosts = context.watch<NewPostsNotifier>();
    final pageProvider = context.read<PageControllerProvider>();

    return GestureDetector(
      onTap: () {
        newPosts.markActive();
        pageProvider.goToPage(1);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          // color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color.fromARGB(255, 128, 117, 117).withOpacity(0.3),
            width: 0.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.close, size: 18),
            const SizedBox(width: 6),
            Text(
              newPosts.newCount > 0
                  ? '${newPosts.newCount} New Post${newPosts.newCount > 1 ? 's' : ''}'
                  : 'History',
              style: const TextStyle(
                // color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// ==================== END HOME ====================

// ==================== HOMEPAGE (MAIN) ====================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();
    final pageControllerProvider = context.watch<PageControllerProvider>();
    final friendVm = context.watch<FriendViewModel>();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      // ĐÃ LOẠI BỎ backgroundColor: Colors.black → dùng theme mặc định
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
              label: friendVm.isLoading
                  ? "..."
                  : "${friendVm.friends.length} Friends",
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
          : Consumer<HomeViewModel>(
              builder: (context, vm, child) {
                final allPosts = <dynamic>[
                  ...vm.sentPosts,
                  ...vm.receivedPosts,
                ];
                allPosts.sort(
                  (a, b) => b.post.createdAt.compareTo(a.post.createdAt),
                );

                return Stack(
                  children: [
                    // === PAGEVIEW ===
                    PageView.builder(
                      controller: pageControllerProvider.pageController,
                      scrollDirection: Axis.vertical,
                      itemCount: allPosts.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          // MARK ACTIVE KHI VÀO TRANG CAMERA
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            context.read<NewPostsNotifier>().markActive();
                          });
                          return const Home();
                        }

                        final item = allPosts[index - 1];
                        final PostReceivedItem displayItem = (
                          post: item.post,
                          user: item.user,
                          share: item is PostSentItem
                              ? item.shares.isNotEmpty
                                    ? item.shares.first
                                    : Share(
                                        id: '',
                                        postId: item.post.id,
                                        receiverId: '',
                                        emoji: null,
                                        createdAt: item.post.createdAt,
                                        updatedAt: item.post.createdAt,
                                      )
                              : item.share,
                        );

                        return PostCard(
                          parentController:
                              pageControllerProvider.pageController,
                          postItem: displayItem,
                        );
                      },
                    ),
                  ],
                );
              },
            ),
    );
  }
}
// ==================== END HOMEPAGE ====================
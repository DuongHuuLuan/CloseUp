// home_page.dart
// ignore_for_file: deprecated_member_use
import 'package:native_device_orientation/native_device_orientation.dart';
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
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Bạn có thể không cần provider ở đây nếu nó được cung cấp bên trên
  // late final CameraProvider provider;

  @override
  void initState() {
    super.initState();
    // Vui lòng kiểm tra lại nơi bạn khởi tạo camera provider
  }

  @override
  void dispose() {
    super.dispose();
    // CameraProvider nên được dispose ở nơi nó được tạo (ví dụ: trên HomePage)
    // hoặc tự dispose nếu nó là transient.
  }

  @override
  Widget build(BuildContext context) {
    // 💡 SỬ DỤNG LayoutBuilder THAY VÌ OrientationBuilder
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isPortrait = constraints.maxWidth < constraints.maxHeight;

        // Trả về một widget duy nhất (Center) chứa logic layout
        return Center(
          child: _buildCameraLayout(
            context,
            isPortrait: isPortrait,
            constraints: constraints,
          ),
        );
      },
    );
  }

  // Gộp logic layout DỌC và NGANG vào một hàm duy nhất
  Widget _buildCameraLayout(
    BuildContext context, {
    required bool isPortrait,
    required BoxConstraints constraints,
  }) {
    final size = MediaQuery.of(context).size;

    if (isPortrait) {
      // 📐 Logic layout dọc (Portrait)
      final double cardWidth = size.width * 0.9;
      final double cardHeight = cardWidth;

      return Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const Spacer(),
          Center(
            child: Column(
              children: [
                // Dọc: Truyền kích thước cố định
                CameraCard(
                  height: cardHeight,
                  width: cardWidth,
                  borderRadius: 40,
                ),
                const SizedBox(height: 30),
                _buildCameraButtons(context, isPortrait: true),
              ],
            ),
          ),
          const Spacer(),
          _buildBottomRow(context),
          const SizedBox(height: 10),
        ],
      );
    } else {
      // 📐 Logic layout ngang (Landscape)

      // Vẫn sử dụng NativeDeviceOrientationReader để xoay nút
      return NativeDeviceOrientationReader(
        useSensor: true,
        builder: (context) {
          final native = NativeDeviceOrientationReader.orientation(context);

          final bool buttonsOnLeft =
              native == NativeDeviceOrientation.landscapeRight ||
              native == NativeDeviceOrientation.unknown;

          final bool buttonsOnRight =
              native == NativeDeviceOrientation.landscapeLeft;

          return Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (buttonsOnLeft) ...[
                      _buildCameraButtons(context, isPortrait: false),
                      const SizedBox(width: 20),
                    ],
                    Expanded(
                      child: AspectRatio(
                        aspectRatio: 1.0,
                        child: CameraCard(
                          height: null,
                          width: null,
                          borderRadius: 30,
                        ),
                      ),
                    ),
                    if (buttonsOnRight) ...[
                      const SizedBox(width: 20),
                      _buildCameraButtons(context, isPortrait: false),
                    ],
                  ],
                ),
              ),
              // ⚡ Sửa bottom row
              Positioned(
                bottom: 20, // khoảng cách từ dưới
                left: 0,
                right: 0,
                child: Center(child: _buildBottomRow(context)),
              ),
            ],
          );
        },
      );
    }
  }

  // Cập nhật hàm này để nhận biết Orientation
  Widget _buildCameraButtons(BuildContext context, {required bool isPortrait}) {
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
                          // 🔑 Home() được giữ nguyên trong PageView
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
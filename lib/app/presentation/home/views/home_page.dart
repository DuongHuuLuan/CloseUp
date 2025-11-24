// ignore_for_file: deprecated_member_use
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:native_device_orientation/native_device_orientation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/presentation/home/viewmodels/home_vm.dart';
import 'package:locket_clone/app/presentation/home/views/helper/camera_provider.dart';
import 'package:locket_clone/app/presentation/home/views/helper/page_controller_provider.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/post_card.dart';
import 'package:locket_clone/app/presentation/shared/camera_card.dart';
import 'package:provider/provider.dart';
import '../../shared/custom_button.dart';

// ==================== HOME (CAMERA PAGE) ====================
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isPortrait = constraints.maxWidth < constraints.maxHeight;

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

  Widget _buildCameraLayout(
    BuildContext context, {
    required bool isPortrait,
    required BoxConstraints constraints,
  }) {
    final size = MediaQuery.of(context).size;

    if (isPortrait) {
      final double cardWidth = size.width * 0.9;
      final double cardHeight = cardWidth;

      return Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const Spacer(),
          Center(
            child: Column(
              children: [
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

              Positioned(
                bottom: 20,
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
    final pageProvider = context.read<PageControllerProvider>();

    return GestureDetector(
      onTap: () {
        context.read<HomeViewModel>().markActive();
        pageProvider.goToPage(1);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color.fromARGB(255, 128, 117, 117).withOpacity(0.3),
            width: 0.5,
          ),
        ),
        child: Selector<HomeViewModel, (bool, int)>(
          selector: (_, vm) => (vm.isPostLoading, vm.newCount),
          builder: (context, data, child) {
            final isPostLoading = data.$1;
            final newCount = data.$2;

            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isPostLoading)
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                else if (newCount <= 0)
                  const Icon(Icons.close, size: 18),
                const SizedBox(width: 6),
                Text(
                  isPostLoading
                      ? 'Loading...'
                      : newCount > 0
                      ? '$newCount Post${newCount > 1 ? 's' : ''}'
                      : 'History',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late PageControllerProvider _pageControllerProvider;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pageControllerProvider = context.read<PageControllerProvider>();
      _pageControllerProvider.pageController.addListener(_onPageChanged);
    });
  }

  void _onPageChanged() {
    if (!_pageControllerProvider.pageController.hasClients ||
        _pageControllerProvider.pageController.page == null) {
      return;
    }

    if (_pageControllerProvider.pageController.page == 0) {
      // ignore: unused_local_variable
      final vm = context.read<HomeViewModel>();
    }
  }

  @override
  void dispose() {
    _pageControllerProvider.pageController.removeListener(_onPageChanged);
    super.dispose();
  }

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
              label: vm.isLoading ? "..." : "${vm.friends.length} Friends",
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
                final allPosts = vm.allPosts;

                return Stack(
                  children: [
                    PageView.builder(
                      controller: pageControllerProvider.pageController,
                      scrollDirection: Axis.vertical,
                      itemCount: allPosts.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return const Home();
                        }

                        final item = allPosts[index - 1];

                        List<Share> relatedShares = [];
                        if (item is PostSentItem) {
                          relatedShares = item.shares;
                        } else if (item is PostReceivedItem) {
                          relatedShares = [item.share];
                        }

                        return PostCard(
                          parentController:
                              pageControllerProvider.pageController,
                          postItem: item,
                          allRelatedShares: relatedShares,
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

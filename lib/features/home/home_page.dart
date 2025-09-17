import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/core/styles/colors.dart';
import 'package:locket_clone/core/styles/fonts.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_photo_card.dart';
import '../../core/widgets/custom_search.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset được xử lý ở Scaffold gốc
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
      body: PageView(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        children: [
          const Home(),
          // Bỏ Scaffold bên trong Post
          Post(parentController: _pageController),
        ],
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

class Post extends StatefulWidget {
  final PageController parentController;
  const Post({super.key, required this.parentController});

  @override
  State<Post> createState() => _PostState();
}

class _PostState extends State<Post> {
  late final FocusNode _searchFocusNode;
  double _keyboardHeight = 0;

  @override
  void initState() {
    super.initState();
    _searchFocusNode = FocusNode();
    _searchFocusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Lấy keyboardHeight trong hàm build, nơi context luôn hợp lệ
    final double keyboardHeight = MediaQuery.of(context).viewInsets.bottom - 10;

    return Stack(
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is OverscrollNotification &&
                notification.overscroll < 0) {
              widget.parentController.previousPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.ease,
              );
              return true;
            }
            return false;
          },
          child: PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: 5,
            itemBuilder: (context, index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      CustomPhotoCard(
                        imagePath: 'assets/images/test.png',
                        height: 300,
                        width: 300,
                        borderRadius: 30,
                        overlay: CustomButton(
                          label: 'Bài số $index',
                          icon: Icons.favorite,
                          btnWidth: 200,
                          btnHeight: 30,
                          btnColor: AppColors.secondary,
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomButton(
                            imagePath: 'assets/images/test.png',
                            btnHeight: 30,
                            btnWidth: 30,
                            radius: 30,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Người đăng $index',
                            style: TextStyle(
                              color: AppFonts.color.variant(context),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(),
                  //sửa tại đây
                  // const Expanded(child: SizedBox(), flex: 1),
                ],
              );
            },
          ),
        ),

        Positioned(
          bottom: keyboardHeight > 0 ? keyboardHeight + 15 : 30 + 70 + 15,
          left: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: CustomSearch(
              hintText: "Send message...",
              focusNode: _searchFocusNode,
            ),
          ),
        ),
        Positioned(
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
                icon: Icons.more_horiz,
                iconSize: 28,
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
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
        ),
      ],
    );
  }
}

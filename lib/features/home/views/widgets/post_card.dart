import 'package:flutter/material.dart';
import 'package:locket_clone/core/styles/colors.dart';
import 'package:locket_clone/core/styles/fonts.dart';
import 'package:locket_clone/core/widgets/custom_button.dart';
import 'package:locket_clone/core/widgets/custom_photo_card.dart';
import 'package:locket_clone/features/home/entities/post.dart';
import 'package:locket_clone/features/home/views/widgets/bottom_bar.dart';
import 'package:locket_clone/features/home/views/widgets/send_message_bar.dart';

class PostCard extends StatefulWidget {
  final PageController parentController;
  final Post post; // 👈 Dữ liệu bài viết

  const PostCard({
    super.key,
    required this.parentController,
    required this.post,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late final FocusNode _searchFocusNode;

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
          child: Transform.translate(
            offset: const Offset(0, -70),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomPhotoCard(
                    imagePath: widget.post.imagePath,
                    height: 300,
                    width: 300,
                    borderRadius: 30,
                    overlay: CustomButton(
                      label: widget.post.caption,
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
                        imagePath: widget.post.imagePath,
                        btnHeight: 30,
                        btnWidth: 30,
                        radius: 30,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        widget.post.authorName,
                        style: TextStyle(
                          color: AppFonts.color.variant(context),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        // Thanh nhập tin nhắn
        SendMessageBar(focusNode: _searchFocusNode),
        // Thanh công cụ bên dưới
        const BottomBar(),
      ],
    );
  }
}

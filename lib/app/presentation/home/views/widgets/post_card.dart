import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/colors.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:locket_clone/app/presentation/shared/custom_photo_card.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/bottom_bar.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/reply_input.dart';

class PostCard extends StatefulWidget {
  final PageController parentController;
  final PostReceivedItem postItem;

  const PostCard({
    super.key,
    required this.parentController,
    required this.postItem,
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
    final post = widget.postItem.post;
    final user = widget.postItem.user;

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
                    imagePath: post.imageUrl,
                    height: 300,
                    width: 300,
                    borderRadius: 30,
                    overlay: CustomButton(
                      label: post.caption,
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
                        imagePath: post.imageUrl,
                        btnHeight: 30,
                        btnWidth: 30,
                        radius: 30,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        user.firstName,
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
        ReplyInput(focusNode: _searchFocusNode),
        // Thanh công cụ bên dưới
        const BottomBar(),
      ],
    );
  }
}

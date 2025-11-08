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
    final orientation = MediaQuery.of(context).orientation;
    final screenSize = MediaQuery.of(context).size;
    double cardWidth;
    double cardHeight;

    if (orientation == Orientation.portrait) {
      cardWidth = screenSize.width * 0.9; // 90% chiều ngang
      cardHeight = screenSize.height * 0.45; // 45% chiều cao màn hình
    } else {
      cardWidth = screenSize.width * 0.45; // 45% chiều ngang
      cardHeight = screenSize.height * 0.8; // 80% chiều cao màn hình
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          fit: StackFit.expand,
          children: [
            // Nội dung chính (ảnh + tên user / khi ngang: ảnh + user + small reply)
            Center(
              child: orientation == Orientation.portrait
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomPhotoCard(
                          imagePath: post.imageUrl,
                          width: cardWidth,
                          height: cardHeight,
                          borderRadius: 50,
                          overlay: post.caption != null
                              ? CustomButton(
                                  label: post.caption,
                                  btnWidth: 200,
                                  btnHeight: 40,
                                  onPressed: () {},
                                )
                              : null, // nếu rỗng thì không hiện gì
                        ),

                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomButton(
                              imagePath: user.avatarUrl,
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
                        SizedBox(height: 90),
                      ],
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32.0,
                        vertical: 20,
                      ),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 800),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // BÊN TRÁI: user + search + bottom bar
                            Expanded(
                              flex: 2,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 15,
                                      bottom: 10,
                                    ),
                                    child: Row(
                                      children: [
                                        CustomButton(
                                          imagePath: user.avatarUrl,
                                          btnHeight: 40,
                                          btnWidth: 40,
                                          radius: 40,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          user.firstName,
                                          style: TextStyle(
                                            fontSize: 18,
                                            color: AppFonts.color.variant(
                                              context,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ReplyInput(
                                      focusNode: _searchFocusNode,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  // const BottomBar(), // nằm dưới search
                                ],
                              ),
                            ),

                            const SizedBox(width: 40),

                            // BÊN PHẢI: ảnh chính
                            Expanded(
                              flex: 3,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: CustomPhotoCard(
                                  imagePath: post.imageUrl,
                                  width: cardWidth,
                                  height: cardHeight,
                                  borderRadius: 40,
                                  overlay: post.caption != null
                                      ? CustomButton(
                                          label: post.caption,
                                          btnWidth: 200,
                                          btnHeight: 40,
                                          onPressed: () {},
                                        )
                                      : null,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),

            if (orientation == Orientation.portrait)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom > 0
                    ? MediaQuery.of(context).viewInsets.bottom + 10
                    : MediaQuery.of(context).padding.bottom + 110,
                child: ReplyInput(focusNode: _searchFocusNode),
              ),

            Align(
              alignment: orientation == Orientation.portrait
                  ? Alignment.bottomCenter
                  : Alignment.bottomLeft,
              child: Padding(
                padding: orientation == Orientation.portrait
                    ? const EdgeInsets.only(bottom: 16)
                    : const EdgeInsets.only(left: 16, bottom: 8),
                child: orientation == Orientation.portrait
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [BottomBar(imageUrl: post.imageUrl)],
                      ) // giữa hoàn toàn theo chiều ngang
                    : BottomBar(imageUrl: post.imageUrl),
              ),
            ),
          ],
        );
      },
    );
  }
}

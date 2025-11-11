import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:locket_clone/app/presentation/shared/custom_photo_card.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/bottom_bar.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/reply_input.dart';
import 'package:locket_clone/app/domain/models/share.dart'; // THÊM DÒNG NÀY

class PostCard extends StatefulWidget {
  final PageController parentController;
  final dynamic postItem;
  final List<Share>? allRelatedShares;

  const PostCard({
    super.key,
    required this.parentController,
    required this.postItem,
    this.allRelatedShares, // THÊM DÒNG NÀY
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

  Map<String, int> _groupReactions(List<Share>? shares) {
    final Map<String, int> reactionMap = {};
    if (shares != null) {
      for (final share in shares) {
        final emoji = share.emoji;
        if (emoji != null && emoji.trim().isNotEmpty) {
          reactionMap[emoji] = (reactionMap[emoji] ?? 0) + 1;
        }
      }
    }
    return reactionMap;
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.postItem.post;
    final user = widget.postItem.profile;
    final orientation = MediaQuery.of(context).orientation;
    final screenSize = MediaQuery.of(context).size;
    double cardWidth;
    double cardHeight;

    if (orientation == Orientation.portrait) {
      cardWidth = screenSize.width * 0.9;
      cardHeight = screenSize.height * 0.45;
    } else {
      cardWidth = screenSize.width * 0.45;
      cardHeight = screenSize.height * 0.8;
    }
    final reactionMap = _groupReactions(widget.allRelatedShares);
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          fit: StackFit.expand,
          children: [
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
                        if (reactionMap.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              children: reactionMap.entries.map((entry) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        entry.key, // Biểu tượng cảm xúc
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        entry.value.toString(), // Số lượng
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        const SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomButton(
                              imagePath: user.avatarUrl,
                              btnHeight: 30,
                              btnWidth: 30,
                              radius: 30,
                              userName: user.firstName,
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
                                          userName: user.firstName,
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
                                  if (reactionMap.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(left: 15),
                                      child: Wrap(
                                        spacing: 8,
                                        runSpacing: 4,
                                        children: reactionMap.entries.map((
                                          entry,
                                        ) {
                                          return Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.grey.withOpacity(
                                                0.2,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  entry.key,
                                                  style: const TextStyle(
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  entry.value.toString(),
                                                  style: const TextStyle(
                                                    color: Colors.white70,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ),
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

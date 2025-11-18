import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:locket_clone/app/presentation/shared/custom_photo_card.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/bottom_bar.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/reply_input.dart';
import 'package:locket_clone/app/domain/models/share.dart'; // THÊM DÒNG NÀY
import 'package:provider/provider.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/presentation/home/viewmodels/home_vm.dart';
import 'package:go_router/go_router.dart';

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
  final List<String> _emojis = [
    '❤️',
    '😂',
    '👍',
    '😊',
    '🥳',
    '🎉',
    '🔥',
    '✨',
    '🤩',
    '😎',
  ]; // Danh sách các emoji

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

  void _onReply(String content, {Function? onSuccess}) async {
    final postRepo = context.read<PostRepository>();
    print('PostCard: _onReply called with content: $content');

    // Kiểm tra xem postItem có phải là PostReceivedItem hay không
    if (widget.postItem is PostReceivedItem) {
      print('PostCard: postItem is PostReceivedItem');
      final PostReceivedItem receivedItem = widget.postItem;
      final posterId = receivedItem.post.posterId;
      final shareId = receivedItem.share.id;
      print('PostCard: posterId: $posterId, shareId: $shareId');

      try {
        await postRepo.replyPostReceived(posterId, shareId, content);
        onSuccess?.call();
        print('PostCard: replyPostReceived successful.');
      } catch (e) {
        print('PostCard: Error calling replyPostReceived: $e');
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Không thể gửi tin nhắn: $e')));
        }
      }
    } else {
      print(
        'PostCard: postItem is NOT PostReceivedItem. Type: ${widget.postItem.runtimeType}',
      );
      // Xử lý trường hợp không phải là PostReceivedItem (ví dụ: PostSentItem)
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Không thể trả lời bài đăng này.')),
        );
      }
    }
  }

  void _sendEmoji(String emoji) async {
    if (widget.postItem is PostReceivedItem) {
      final postRepo = context.read<PostRepository>();
      final PostReceivedItem receivedItem = widget.postItem;
      final share = receivedItem.share;

      try {
        await postRepo.sendEmoji(share, emoji);
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Đã gửi emoji: $emoji')));
        }
      } catch (e) {
        print('PostCard: Error sending emoji: $e');
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Không thể gửi emoji: $e')));
        }
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Không thể gửi emoji cho bài đăng này.'),
          ),
        );
      }
    }
  }

  void _onDeleteAction({
    String? shareId,
    String? postId,
    required bool isMyPost,
  }) async {
    final homeViewModel = context.read<HomeViewModel>();
    try {
      if (isMyPost && postId != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                CircularProgressIndicator(color: Colors.white),
                SizedBox(width: 16),
                Text('Đang xóa bài đăng của bạn...'),
              ],
            ),
            duration: Duration(minutes: 1),
          ),
        );
        await homeViewModel.deleteMyPost(postId);
        if (mounted) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.white),
                  SizedBox(width: 10),
                  Text('Đã xóa bài đăng của bạn thành công!'),
                ],
              ),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 3),
            ),
          );
          context.goNamed('home');
        }
      } else if (!isMyPost && shareId != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                CircularProgressIndicator(color: Colors.white),
                SizedBox(width: 16),
                Text('Đang xóa bài đăng được chia sẻ...'),
              ],
            ),
            duration: Duration(minutes: 1),
          ),
        );
        await homeViewModel.deleteShare(shareId);
        if (mounted) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.white),
                  SizedBox(width: 10),
                  Text('Đã xóa bài đăng được chia sẻ thành công!'),
                ],
              ),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 3),
            ),
          );
          context.goNamed('home');
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Không thể xác định bài đăng để xóa.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi khi xóa bài đăng: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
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
    print(
      'PostCard: build called. postItem runtimeType: ${widget.postItem.runtimeType}',
    );
    print(
      'PostCard: postItem is PostReceivedItem: ${widget.postItem is PostReceivedItem}',
    );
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
      cardHeight = screenSize.height * 0.4;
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
                        Stack(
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
                          ],
                        ),
                        // EMOJI PICKER (CHẾ ĐỘ DỌC)
                        if (widget.postItem is PostReceivedItem)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 1.0),
                            child: SizedBox(
                              height: 50,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: _emojis
                                      .map(
                                        (e) => GestureDetector(
                                          onTap: () => _sendEmoji(e),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0,
                                            ),
                                            child: Text(
                                              e,
                                              style: const TextStyle(
                                                fontSize: 32,
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                            ),
                          ),
                        const SizedBox(height: 5),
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
                        const SizedBox(height: 10),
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
                                  // EMOJI PICKER (CHẾ ĐỘ NGANG)
                                  if (widget.postItem is PostReceivedItem)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 15,
                                        bottom: 10.0,
                                      ),
                                      child: SizedBox(
                                        height: 50,
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: _emojis
                                                .map(
                                                  (e) => GestureDetector(
                                                    onTap: () => _sendEmoji(e),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 8.0,
                                                          ),
                                                      child: Text(
                                                        e,
                                                        style: const TextStyle(
                                                          fontSize: 32,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                )
                                                .toList(),
                                          ),
                                        ),
                                      ),
                                    ),
                                  SizedBox(
                                    width: double.infinity,
                                    child: (widget.postItem is PostReceivedItem)
                                        ? ReplyInput(
                                            focusNode: _searchFocusNode,
                                            onSend: _onReply,
                                          )
                                        : const SizedBox.shrink(),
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
                                child: Stack(
                                  children: [
                                    CustomPhotoCard(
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
                                  ],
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
                child: (widget.postItem is PostReceivedItem)
                    ? ReplyInput(focusNode: _searchFocusNode, onSend: _onReply)
                    : const SizedBox.shrink(),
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
                        children: [
                          BottomBar(
                            imageUrl: post.imageUrl,
                            shareId: (widget.postItem is PostReceivedItem)
                                ? (widget.postItem as PostReceivedItem).share.id
                                : null,
                            postId: (widget.postItem is PostSentItem)
                                ? (widget.postItem as PostSentItem).post.id
                                : null,
                            isMyPost: widget.postItem is PostSentItem,
                            onDeleteAction: _onDeleteAction,
                          ),
                        ],
                      ) // giữa hoàn toàn theo chiều ngang
                    : BottomBar(
                        imageUrl: post.imageUrl,
                        shareId: (widget.postItem is PostReceivedItem)
                            ? (widget.postItem as PostReceivedItem).share.id
                            : null,
                        postId: (widget.postItem is PostSentItem)
                            ? (widget.postItem as PostSentItem).post.id
                            : null,
                        isMyPost: widget.postItem is PostSentItem,
                        onDeleteAction: _onDeleteAction,
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}

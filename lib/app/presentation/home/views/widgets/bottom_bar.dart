import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/home/viewmodels/home_vm.dart';
import 'package:locket_clone/app/presentation/home/views/helper/page_controller_provider.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:provider/provider.dart';
import 'package:saver_gallery/saver_gallery.dart';
import 'package:share_plus/share_plus.dart';

class BottomBar extends StatelessWidget {
  final String? imageUrl;
  final String? shareId;
  final String? postId;
  final bool isMyPost;
  final Function(String emoji)? onEmojiSelected;

  const BottomBar({
    super.key,
    this.imageUrl,
    this.shareId,
    this.postId,
    required this.isMyPost,
    this.onEmojiSelected,
    this.onDeleteAction,
  });

  final Function({String? shareId, String? postId, required bool isMyPost})?
  onDeleteAction;

  Future<void> _saveImage(BuildContext context) async {
    if (imageUrl == null || imageUrl!.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Không có ảnh để lưu')));
      return;
    }

    try {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              CircularProgressIndicator(color: Colors.white),
              SizedBox(width: 16),
              Text('Đang lưu ảnh...'),
            ],
          ),
          duration: Duration(minutes: 1),
        ),
      );

      final filePath = imageUrl!.replaceFirst('file://', '');

      final bytes = await File(filePath).readAsBytes();

      final result = await SaverGallery.saveImage(
        Uint8List.fromList(bytes),
        quality: 100,
        fileName: "locket_${DateTime.now().millisecondsSinceEpoch}.jpg",
        androidRelativePath: "Pictures/locket_clone",
        skipIfExists: false,
      );

      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      if (result.isSuccess && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 10),
                Text('Đã lưu vào Album "locket_clone"'),
              ],
            ),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
      } else if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Không thể lưu ảnh'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi khi lưu: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttons = [
      // nút 1
      CustomButton(
        icon: Icons.grid_view,
        iconSize: 28,
        onPressed: () => context.pushNamed(
          'history',
          extra: Provider.of<HomeViewModel>(context, listen: false),
        ),
        btnWidth: 70,
        btnHeight: 70,
        radius: 35,
      ),

      // nút camera
      CustomButton(
        icon: Icons.camera_alt,
        iconSize: 28,
        onPressed: () => context.read<PageControllerProvider>().goToPage(0),
        btnWidth: 70,
        btnHeight: 70,
        radius: 35,
      ),

      // nút more
      CustomButton(
        icon: Icons.more_horiz,
        iconSize: 28,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            backgroundColor: Colors.transparent,
            builder: (_) => Container(
              decoration: BoxDecoration(
                color: AppThemes.colors(context).surface,

                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        margin: EdgeInsets.all(12),
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.share,
                          color: AppThemes.colors(context).primary,
                        ),
                        title: Text(
                          'Chia sẻ',
                          style: TextStyle(
                            color: AppThemes.colors(context).onSurface,
                          ),
                        ),

                        onTap: () async {
                          Navigator.pop(context);
                          if (imageUrl == null || imageUrl!.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Không có ảnh để chia sẻ'),
                              ),
                            );
                            return;
                          }

                          try {
                            // ✅ Xử lý đường dẫn local (bỏ "file://")
                            final filePath = imageUrl!.replaceFirst(
                              'file://',
                              '',
                            );

                            // ✅ Kiểm tra file tồn tại
                            final file = File(filePath);
                            if (!await file.exists()) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('File không tồn tại'),
                                ),
                              );
                              return;
                            }

                            await Share.shareXFiles([
                              XFile(file.path),
                            ], text: 'Chia sẻ ảnh từ Locket Clone 💛');
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Lỗi khi chia sẻ: $e'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                      ),

                      ListTile(
                        leading: Icon(
                          Icons.download,
                          color: AppThemes.colors(context).tertiary,
                        ),
                        title: Text('Lưu ảnh'),
                        onTap: () {
                          Navigator.pop(context);
                          _saveImage(context);
                        },
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.flag,
                          color: AppThemes.colors(context).secondary,
                        ),
                        title: const Text('Báo cáo'),
                        onTap: () async {
                          Navigator.pop(context);

                          if (imageUrl == null || imageUrl!.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Không có ảnh để báo cáo'),
                              ),
                            );
                            return;
                          }

                          try {
                            // Xử lý đường dẫn local (loại bỏ file://)
                            final filePath = imageUrl!.replaceFirst(
                              'file://',
                              '',
                            );
                            final file = File(filePath);

                            if (!await file.exists()) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Không tìm thấy ảnh để báo cáo',
                                  ),
                                ),
                              );
                              return;
                            }

                            // Share ảnh, cho phép chọn app (Gmail, Messenger, v.v.)
                            await Share.shareXFiles(
                              [XFile(file.path)],
                              subject: 'Báo cáo ảnh vi phạm',
                              text:
                                  'Ảnh vi phạm được đính kèm.\nVui lòng kiểm tra và xử lý.',
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Lỗi khi chia sẻ: $e')),
                            );
                          }
                        },
                      ),

                      if (onDeleteAction != null &&
                          (shareId != null || postId != null))
                        ListTile(
                          leading: Icon(
                            Icons.delete_forever,
                            color: AppThemes.colors(context).error,
                          ),
                          title: Text(
                            isMyPost
                                ? 'Xóa bài đăng của tôi'
                                : 'Xóa bài đăng được chia sẻ',
                            style: TextStyle(
                              color: AppThemes.colors(context).onSurface,
                            ),
                          ),
                          onTap: () {
                            Navigator.pop(context); // Close the bottom sheet
                            onDeleteAction!(
                              shareId: shareId,
                              postId: postId,
                              isMyPost: isMyPost,
                            );
                          },
                        ),

                      SizedBox(height: 10),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          'Hủy',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
        btnWidth: 70,
        btnHeight: 70,
        radius: 35,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isPortrait =
            MediaQuery.of(context).orientation == Orientation.portrait;
        return Padding(
          padding: EdgeInsets.only(
            top: 8,
            left: isPortrait ? 0 : 16,
            bottom: 15,
          ),
          child: Row(
            mainAxisAlignment: isPortrait
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: buttons
                .asMap()
                .entries
                .map(
                  (e) => [
                    e.value,
                    if (e.key < buttons.length - 1)
                      SizedBox(width: isPortrait ? 35 : 20),
                  ],
                )
                .expand((i) => i)
                .toList(),
          ),
        );
      },
    );
  }
}

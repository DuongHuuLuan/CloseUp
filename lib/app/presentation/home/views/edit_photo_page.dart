import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/presentation/home/views/helper/camera_provider.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:locket_clone/app/presentation/shared/custom_photo_card.dart';
import 'package:locket_clone/app/presentation/shared/custom_search.dart';
import 'package:provider/provider.dart';

class EditPhotoPage extends StatelessWidget {
  final String? imagePath;
  const EditPhotoPage({super.key, this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  onPressed: () {},
                  icon: Icons.rotate_left,
                  radius: 20,
                  iconSize: 25,
                ),
                const SizedBox(width: 10),
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  radius: 20,
                  onPressed: () {},
                  icon: Icons.rotate_right,
                  iconSize: 25,
                ),
              ],
            ),
            Row(
              children: [
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  radius: 20,
                  onPressed: () async {
                    if (imagePath != null) {
                      final file = File(imagePath!);
                      if (await file.exists()) {
                        await file.delete();
                      }
                    }
                    context.pop();
                  },
                  icon: Icons.arrow_back,
                  iconSize: 25,
                ),
                const SizedBox(width: 10),
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  radius: 20,
                  onPressed: () async {
                    final repo = context.read<PostRepository>();
                    final cameraProvider = context.read<CameraProvider>();
                    final post = Post(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      posterId: 'u0',
                      imageUrl: cameraProvider.lastPicture!.path,
                      caption: null,
                      createdAt: DateTime.now(),
                      updatedAt: DateTime.now(),
                    );

                    await repo.upsert(post);

                    print('>>> UPSERT DONE');

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Đã lưu bài post thành công!'),
                      ),
                    );
                  },
                  icon: Icons.save,
                  iconSize: 25,
                ),
              ],
            ),
          ],
        ),
      ),

      // PHẦN THÂN - responsive
      body: LayoutBuilder(
        builder: (context, constraints) {
          final orientation = MediaQuery.of(context).orientation;
          final aspectRatio = 4 / 5; // ảnh đứng

          double width, height;

          final maxRatio = constraints.maxHeight / constraints.maxWidth;
          if (maxRatio > 1.3) {
            height = constraints.maxHeight * 0.6;
            width = height;
          } else {
            width = constraints.maxWidth * 0.4;
            height = width / (3 / 2);
          }

          return Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: CustomPhotoCard(
                  imagePath: imagePath ?? '',
                  width: width,
                  height: height,
                  borderRadius: 40,
                  overlay: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: CustomSearch(
                      hintText: "Nhập tiêu đề....",
                      onChanged: (value) {},
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),

      // Thanh công cụ dưới cùng
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              CustomButton(
                btnHeight: 50,
                btnWidth: 50,
                icon: Icons.crop_rotate,
                iconSize: 25,
                onPressed: () {},
              ),
              CustomButton(
                btnHeight: 50,
                btnWidth: 50,
                icon: Icons.opacity,
                iconSize: 25,
                onPressed: () {},
              ),
              CustomButton(
                btnHeight: 50,
                btnWidth: 50,
                icon: Icons.wb_sunny,
                iconSize: 25,
                onPressed: () {},
              ),
              CustomButton(
                btnHeight: 50,
                btnWidth: 50,
                icon: Icons.emoji_emotions,
                iconSize: 25,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

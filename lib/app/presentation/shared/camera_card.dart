// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member, use_build_context_synchronously

import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/presentation/home/views/helper/camera_provider.dart';
import 'package:provider/provider.dart';

class CameraCard extends StatefulWidget {
  final double? height;
  final double? width;
  final double borderRadius;
  final Widget? overlay;

  const CameraCard({
    super.key,
    required this.height,
    required this.width,
    required this.borderRadius,
    this.overlay,
  });

  @override
  State<CameraCard> createState() => _CameraCardState();
}

class _CameraCardState extends State<CameraCard> with WidgetsBindingObserver {
  late CameraProvider cameraProvider;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    cameraProvider = context.read<CameraProvider>();
    // Khởi tạo camera khi page lần đầu build
    cameraProvider.resetCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    cameraProvider.controller?.dispose(); // Giải phóng buffer
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!cameraProvider.isInitialized) return;

    if (state == AppLifecycleState.inactive) {
      cameraProvider.controller?.pausePreview();
    } else if (state == AppLifecycleState.resumed) {
      cameraProvider.controller?.resumePreview();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CameraProvider>(
      builder: (context, cameraProvider, child) {
        Widget childWidget;

        if (cameraProvider.lastPicture != null) {
          childWidget = Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                child: Image.file(
                  File(cameraProvider.lastPicture!.path),
                  height: widget.height,
                  width: widget.width,
                  fit: BoxFit.cover,
                ),
              ),
              // Nút xóa
              Positioned(
                top: 8,
                right: 18,
                child: GestureDetector(
                  onTap: () async {
                    cameraProvider.lastPicture = null;
                    await cameraProvider.controller?.resumePreview();
                    cameraProvider.notifyListeners();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(8),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
              // Nút edit
              Positioned(
                top: 8,
                right: 60,
                child: GestureDetector(
                  onTap: () {
                    context.push(
                      '/edit_photo',
                      extra: cameraProvider.lastPicture!.path,
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(8),
                    child: const Icon(
                      Icons.edit,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 102,
                child: GestureDetector(
                  onTap: () async {
                    final repo = context.read<PostRepository>();

                    final post = Post(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      posterId: 'u0',
                      imageUrl: cameraProvider.lastPicture!.path,
                      caption: null,
                      createdAt: DateTime.now(),
                      updatedAt: DateTime.now(),
                    );

                    await repo.upsert(post);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Đã lưu bài post thành công!'),
                      ),
                    );
                  },

                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(8),
                    child: const Icon(
                      Icons.save,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          );
        } else if (!cameraProvider.isInitialized ||
            cameraProvider.controller == null) {
          childWidget = Container(
            height: widget.height,
            width: widget.width,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(widget.borderRadius),
            ),
            child: const Center(child: CircularProgressIndicator()),
          );
        } else {
          childWidget = ClipRRect(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            child: SizedBox(
              height: (widget.height != null && widget.height! > 0)
                  ? widget.height
                  : null,
              width: (widget.width != null && widget.width! > 0)
                  ? widget.width
                  : null,
              child: CameraPreview(cameraProvider.controller!),
            ),
          );
        }

        return Stack(
          alignment: Alignment.center,
          children: [childWidget, if (widget.overlay != null) widget.overlay!],
        );
      },
    );
  }
}

import 'dart:io';
import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/presentation/home/views/helper/camera_provider.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:locket_clone/app/presentation/shared/custom_search.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

enum EditTool { none, brightness, opacity, rotation }

class EditPhotoPage extends StatefulWidget {
  final String? imagePath;
  const EditPhotoPage({super.key, this.imagePath});

  @override
  State<EditPhotoPage> createState() => _EditPhotoPageState();
}

class _EditPhotoPageState extends State<EditPhotoPage> {
  double _brightness = 0; // -0.3 .. 0.3
  double _opacity = 1; // 0.3 .. 1
  double _rotation = 0; // radians
  EditTool _activeTool = EditTool.none;
  final GlobalKey _previewKey = GlobalKey();
  late final TextEditingController _captionController;
  @override
  void initState() {
    super.initState();
    _captionController = TextEditingController();
  }

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  Future<String> _saveEditedImage() async {
    try {
      final boundary =
          _previewKey.currentContext?.findRenderObject()
              as RenderRepaintBoundary?;
      if (boundary == null) return '';

      final image = await boundary.toImage(pixelRatio: 3);
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      if (byteData == null) return '';

      final buffer = byteData.buffer.asUint8List();
      final dir = await getTemporaryDirectory();
      final newPath =
          '${dir.path}/edited_${DateTime.now().millisecondsSinceEpoch}.png';
      final newFile = File(newPath);
      await newFile.writeAsBytes(buffer);

      return newFile.path;
    } catch (e) {
      debugPrint("Save error: $e");
      return '';
    }
  }

  void _toggleTool(EditTool tool) {
    setState(() {
      _activeTool = (_activeTool == tool) ? EditTool.none : tool;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Chỉnh sửa ảnh",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            Row(
              children: [
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  radius: 20,
                  onPressed: () async {
                    if (widget.imagePath != null) {
                      final file = File(widget.imagePath!);
                      if (await file.exists()) await file.delete();
                    }
                    context.pop();
                  },
                  icon: Icons.close,
                ),
                const SizedBox(width: 10),
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  radius: 20,
                  onPressed: () async {
                    final editedPath = await _saveEditedImage();
                    if (editedPath.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Lưu thất bại')),
                      );
                      return;
                    }

                    final repo = context.read<PostRepository>();
                    final post = Post(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      posterId: 'u0',
                      imageUrl: editedPath,
                      caption: _captionController.text.trim().isNotEmpty
                          ? _captionController.text.trim()
                          : null, // LẤY TỪ INPUT
                      createdAt: DateTime.now(),
                      updatedAt: DateTime.now(),
                    );

                    await repo.upsert(post);
                    print('Đã lưu post với caption: "${post.caption}"');
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Đã lưu bài post thành công'),
                        ),
                      );
                      context.pop();
                    }
                  },
                  icon: Icons.check,
                ),
              ],
            ),
          ],
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          double width, height;
          final maxRatio = constraints.maxHeight / constraints.maxWidth;
          if (maxRatio > 1.3) {
            height = constraints.maxHeight * 0.6;
            width = height;
          } else {
            width = constraints.maxWidth * 0.9;
            height = width * (5 / 4);
            if (height > constraints.maxHeight * 0.7) {
              height = constraints.maxHeight * 0.7;
            }
          }

          return Center(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // CHỈ ẢNH + HIỆU ỨNG → ĐƯỢC CHỤP KHI LƯU
                  RepaintBoundary(
                    key: _previewKey,
                    child: _PhotoPreviewCard(
                      imagePath: widget.imagePath,
                      width: width,
                      height: height,
                      borderRadius: 24,
                      rotation: _rotation,
                      brightness: _brightness,
                      opacity: _opacity,
                    ),
                  ),

                  // OVERLAY: CHỈ HIỂN THỊ, KHÔNG BỊ CHỤP
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(12.0),
                      color: Colors.black.withOpacity(0.3),
                      child: CustomSearch(
                        controller: _captionController, // TRUYỀN VÀO
                        hintText: "Nhập tiêu đề....",
                        onChanged: (v) {}, // có thể bỏ
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_activeTool != EditTool.none)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 10,
                    ),
                  ),
                  child: Builder(
                    builder: (_) {
                      switch (_activeTool) {
                        case EditTool.brightness:
                          return Row(
                            children: [
                              const SizedBox(width: 8),
                              const Icon(Icons.brightness_2),
                              Expanded(
                                child: Slider(
                                  min: -0.3,
                                  max: 0.3,
                                  value: _brightness,
                                  onChanged: (v) =>
                                      setState(() => _brightness = v),
                                ),
                              ),
                              Text((_brightness * 100).round().toString()),
                              const SizedBox(width: 8),
                            ],
                          );
                        case EditTool.opacity:
                          return Row(
                            children: [
                              const SizedBox(width: 8),
                              const Icon(Icons.opacity),
                              Expanded(
                                child: Slider(
                                  min: 0.3,
                                  max: 1.0,
                                  value: _opacity,
                                  onChanged: (v) =>
                                      setState(() => _opacity = v),
                                ),
                              ),
                              Text(((_opacity) * 100).round().toString()),
                              const SizedBox(width: 8),
                            ],
                          );
                        case EditTool.rotation:
                          return Row(
                            children: [
                              const SizedBox(width: 8),
                              const Icon(Icons.rotate_right),
                              Expanded(
                                child: Slider(
                                  min: -pi / 2,
                                  max: pi / 2,
                                  value: _rotation,
                                  onChanged: (v) =>
                                      setState(() => _rotation = v),
                                ),
                              ),
                              Text(
                                (_rotation * 180 / pi).round().toString() + "°",
                              ),
                              const SizedBox(width: 8),
                            ],
                          );
                        default:
                          return const SizedBox.shrink();
                      }
                    },
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CustomButton(
                    icon: Icons.wb_sunny_outlined,
                    onPressed: () => _toggleTool(EditTool.brightness),
                    btnHeight: 50,
                    btnWidth: 50,
                  ),
                  CustomButton(
                    icon: Icons.opacity,
                    onPressed: () => _toggleTool(EditTool.opacity),
                    btnHeight: 50,
                    btnWidth: 50,
                  ),
                  CustomButton(
                    icon: Icons.rotate_90_degrees_ccw,
                    onPressed: () => _toggleTool(EditTool.rotation),
                    btnHeight: 50,
                    btnWidth: 50,
                  ),
                  CustomButton(
                    icon: Icons.emoji_emotions_outlined,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Tính năng emoji đang phát triển 😎'),
                        ),
                      );
                    },
                    btnHeight: 50,
                    btnWidth: 50,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhotoPreviewCard extends StatelessWidget {
  final String? imagePath;
  final double width;
  final double height;
  final double borderRadius;
  final double rotation;
  final double brightness;
  final double opacity;

  const _PhotoPreviewCard({
    required this.imagePath,
    required this.width,
    required this.height,
    required this.borderRadius,
    required this.rotation,
    required this.brightness,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    final file = (imagePath != null && imagePath!.isNotEmpty)
        ? File(imagePath!)
        : null;
    final bool hasFile = file != null && file.existsSync();

    final double offset = brightness * 255;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: hasFile
            ? ColorFiltered(
                colorFilter: ColorFilter.matrix([
                  1,
                  0,
                  0,
                  0,
                  offset,
                  0,
                  1,
                  0,
                  0,
                  offset,
                  0,
                  0,
                  1,
                  0,
                  offset,
                  0,
                  0,
                  0,
                  1,
                  0,
                ]),
                child: Opacity(
                  opacity: opacity,
                  child: Transform.rotate(
                    angle: rotation,
                    child: FittedBox(
                      fit: BoxFit.cover,
                      clipBehavior: Clip.hardEdge,
                      child: SizedBox(
                        width: width,
                        height: height,
                        child: Image.file(file, fit: BoxFit.cover),
                      ),
                    ),
                  ),
                ),
              )
            : Container(
                color: Colors.grey[300],
                child: const Center(
                  child: Icon(Icons.photo, size: 48, color: Colors.white70),
                ),
              ),
      ),
    );
  }
}

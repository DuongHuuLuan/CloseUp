import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/sticker.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:locket_clone/app/presentation/shared/custom_search.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:matrix_gesture_detector/matrix_gesture_detector.dart';

enum EditTool { none, brightness, opacity, rotation, sticker }

class EditPhotoPage extends StatefulWidget {
  final String? imagePath;
  const EditPhotoPage({super.key, this.imagePath});

  @override
  State<EditPhotoPage> createState() => _EditPhotoPageState();
}

class _EditPhotoPageState extends State<EditPhotoPage> {
  double _brightness = 0;
  double _opacity = 1;
  double _rotation = 0;
  EditTool _activeTool = EditTool.none;
  final GlobalKey _previewKey = GlobalKey();
  late final TextEditingController _captionController;

  final List<Sticker> _stickers = [];
  Sticker? _selectedSticker;

  // ignore: unused_field
  double _previewWidth = 300;
  // ignore: unused_field
  double _previewHeight = 300;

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

      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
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
      _activeTool = _activeTool == tool ? EditTool.none : tool;
      if (tool != EditTool.sticker) {
        _selectedSticker = null;
      }
    });
  }

  void _addSticker(String emoji) {
    setState(() {
      final newSticker = Sticker(
        id: DateTime.now().millisecondsSinceEpoch,
        emoji: emoji,
        // start centered: use identity (center is provided by Transform alignment in preview)
        matrix: Matrix4.identity()..scale(1.0),
      );
      _stickers.add(newSticker);
      _selectedSticker = newSticker;
      _activeTool = EditTool.none;
    });
  }

  void _deleteSelectedSticker() {
    if (_selectedSticker == null) return;
    setState(() {
      _stickers.removeWhere((s) => s.id == _selectedSticker!.id);
      _selectedSticker = null;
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
                    if (mounted) context.pop();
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
                      if (!mounted) return;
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
                          : null,
                      createdAt: DateTime.now(),
                      updatedAt: DateTime.now(),
                    );

                    await repo.upsert(post);
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Đã lưu bài post thành công'),
                      ),
                    );
                    context.pop();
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
          double width = constraints.maxWidth * 0.9;
          double height = constraints.maxHeight * 0.7;

          _previewWidth = width;
          _previewHeight = height;

          return Center(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Stack(
                alignment: Alignment.center,
                children: [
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
                      stickers: _stickers,
                      selectedSticker: _selectedSticker,
                      onStickerChanged: (sticker) =>
                          setState(() => _selectedSticker = sticker),
                      onStickerDeleted: (sticker) {
                        setState(() {
                          _stickers.remove(sticker);
                          if (_selectedSticker == sticker)
                            _selectedSticker = null;
                        });
                      },
                    ),
                  ),
                  if (_selectedSticker != null)
                    Positioned(
                      top: 12,
                      right: 12,
                      child: GestureDetector(
                        onTap: _deleteSelectedSticker,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: Colors.black26, blurRadius: 4),
                            ],
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 22,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(12.0),
                      color: Colors.black.withAlpha(77),
                      child: CustomSearch(
                        controller: _captionController,
                        hintText: "Nhập tiêu đề....",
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
            if (_activeTool != EditTool.none && _activeTool != EditTool.sticker)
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
                  child: _buildSlider(),
                ),
              ),

            if (_activeTool == EditTool.sticker)
              Container(
                height: 120,
                color: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 8,
                    childAspectRatio: 1,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: _emojiList.length,
                  itemBuilder: (context, index) {
                    final emoji = _emojiList[index];
                    return GestureDetector(
                      onTap: () => _addSticker(emoji),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 32),
                        ),
                      ),
                    );
                  },
                ),
              ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _toolButton(Icons.wb_sunny_outlined, EditTool.brightness),
                  _toolButton(Icons.opacity, EditTool.opacity),
                  _toolButton(Icons.rotate_90_degrees_ccw, EditTool.rotation),
                  _toolButton(Icons.emoji_emotions_outlined, EditTool.sticker),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _toolButton(IconData icon, EditTool tool) {
    final isActive = _activeTool == tool;
    return CustomButton(
      icon: icon,
      onPressed: () => _toggleTool(tool),
      btnHeight: 50,
      btnWidth: 50,
      iconColor: isActive ? Colors.white : Colors.black,
    );
  }

  Widget _buildSlider() {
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
                onChanged: (v) => setState(() => _brightness = v),
              ),
            ),
            Text('${(_brightness * 100).round()}'),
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
                onChanged: (v) => setState(() => _opacity = v),
              ),
            ),
            Text('${(_opacity * 100).round()}%'),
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
                onChanged: (v) => setState(() => _rotation = v),
              ),
            ),
            Text('${(_rotation * 180 / pi).round()}°'),
            const SizedBox(width: 8),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }
}

const List<String> _emojiList = [
  "❤️",
  "😂",
  "😍",
  "🥰",
  "😘",
  "😊",
  "🤔",
  "😢",
  "😎",
  "🥳",
  "🤯",
  "😡",
  "😱",
  "🤗",
  "🤫",
  "😴",
  "🎉",
  "🔥",
  "💯",
  "⭐",
  "💔",
  "✅",
  "❌",
  "💦",
  "🍕",
  "🍔",
  "☕",
  "🌮",
  "🍰",
  "🐶",
  "🐱",
  "🐻",
];

class _PhotoPreviewCard extends StatefulWidget {
  final String? imagePath;
  final double width;
  final double height;
  final double borderRadius;
  final double rotation;
  final double brightness;
  final double opacity;
  final List<Sticker> stickers;
  final Sticker? selectedSticker;
  final void Function(Sticker) onStickerChanged;
  final void Function(Sticker) onStickerDeleted;

  const _PhotoPreviewCard({
    required this.imagePath,
    required this.width,
    required this.height,
    required this.borderRadius,
    required this.rotation,
    required this.brightness,
    required this.opacity,
    required this.stickers,
    required this.selectedSticker,
    required this.onStickerChanged,
    required this.onStickerDeleted,
  });

  @override
  State<_PhotoPreviewCard> createState() => _PhotoPreviewCardState();
}

class _PhotoPreviewCardState extends State<_PhotoPreviewCard> {
  ui.Image? _imageInfo;
  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  Future<void> _loadImage() async {
    if (widget.imagePath == null) return;
    final bytes = await File(widget.imagePath!).readAsBytes();
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    setState(() {
      _imageInfo = frame.image;
    });
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    final screenSize = MediaQuery.of(context).size;

    double containerWidth;
    double containerHeight;

    if (orientation == Orientation.portrait) {
      containerWidth = screenSize.width * 0.9;
      containerHeight = screenSize.height * 0.6;
    } else {
      containerWidth = screenSize.width * 0.5;
      containerHeight = screenSize.height * 0.8;
    }
    if (_imageInfo == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final file = (widget.imagePath != null && widget.imagePath!.isNotEmpty)
        ? File(widget.imagePath!)
        : null;
    final hasFile = file != null && file.existsSync();
    final double offset = widget.brightness * 255;

    return Container(
      width: containerWidth,
      height: containerHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(38),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: hasFile
            ? Stack(
                clipBehavior: Clip.none,
                children: [
                  // Ảnh + hiệu ứng
                  Positioned.fill(
                    child: ColorFiltered(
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
                        opacity: widget.opacity,
                        child: Transform.rotate(
                          angle: widget.rotation,
                          child: Image.file(file, fit: BoxFit.fill),
                        ),
                      ),
                    ),
                  ),

                  // Sticker layer (bên trong RepaintBoundary: sẽ được save)
                  ...widget.stickers.map((sticker) {
                    return Positioned.fill(
                      child: MatrixGestureDetector(
                        onMatrixUpdate: (matrix, _, __, ___) {
                          // cập nhật ma trận cho sticker
                          setState(() {
                            sticker.matrix = matrix.clone();
                          });
                        },
                        child: Transform(
                          transform: sticker.matrix,
                          alignment: Alignment.center,
                          child: GestureDetector(
                            onTap: () => widget.onStickerChanged(sticker),
                            child: Center(
                              child: Text(
                                sticker.emoji,
                                style: TextStyle(
                                  fontSize: 60,
                                  shadows:
                                      widget.selectedSticker?.id == sticker.id
                                      ? [
                                          const Shadow(
                                            color: Colors.white,
                                            blurRadius: 12,
                                          ),
                                          const Shadow(
                                            color: Colors.black38,
                                            blurRadius: 8,
                                            offset: Offset(0, 4),
                                          ),
                                        ]
                                      : null,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ],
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

// STICKER HOÀN HẢO – KHÔNG LỖI, KHÔNG LỆCH
class DraggableSticker extends StatefulWidget {
  final Sticker sticker;
  final bool isSelected;
  final VoidCallback onTap;
  final void Function(Matrix4) onMatrixChanged;
  final VoidCallback onDelete;

  const DraggableSticker({
    super.key,
    required this.sticker,
    required this.isSelected,
    required this.onTap,
    required this.onMatrixChanged,
    required this.onDelete,
  });

  @override
  State<DraggableSticker> createState() => _DraggableStickerState();
}

class _DraggableStickerState extends State<DraggableSticker> {
  late Matrix4 _matrix;

  @override
  void initState() {
    super.initState();
    _matrix = widget.sticker.matrix.clone();
  }

  @override
  void didUpdateWidget(covariant DraggableSticker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sticker.matrix != widget.sticker.matrix) {
      _matrix = widget.sticker.matrix.clone();
    }
  }

  void _onMatrixUpdate(Matrix4 matrix, dynamic _, dynamic __, dynamic ___) {
    setState(() => _matrix = matrix);
    widget.onMatrixChanged(matrix);
  }

  @override
  Widget build(BuildContext context) {
    return MatrixGestureDetector(
      onMatrixUpdate: _onMatrixUpdate,
      child: Transform(
        transform: _matrix,
        alignment: Alignment.center,
        child: GestureDetector(
          onTap: widget.onTap,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Text(
                widget.sticker.emoji,
                style: TextStyle(
                  fontSize: 60,
                  shadows: widget.isSelected
                      ? [
                          const Shadow(color: Colors.white, blurRadius: 10),
                          const Shadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ]
                      : null,
                ),
              ),
              if (widget.isSelected)
                Positioned(
                  top: -12,
                  right: -12,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: (_) => widget.onDelete(),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

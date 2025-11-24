// ignore_for_file: unnecessary_to_list_in_spreads

import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/sticker.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/draggable_sticker.dart';

class PhotoPreviewCard extends StatefulWidget {
  final String? imagePath;
  final double width;
  final double height;
  final double borderRadius;
  final double rotation;
  final double brightness;
  final double opacity;
  final List<Sticker> stickers;
  final Sticker? selectedSticker;
  final void Function(Sticker) onStickerSelected;
  final void Function(Sticker) onStickerDeleted;
  final void Function(Sticker, Matrix4) onStickerMatrixChanged;

  const PhotoPreviewCard({
    super.key,
    required this.imagePath,
    required this.width,
    required this.height,
    required this.borderRadius,
    required this.rotation,
    required this.brightness,
    required this.opacity,
    required this.stickers,
    required this.selectedSticker,
    required this.onStickerSelected,
    required this.onStickerDeleted,
    required this.onStickerMatrixChanged,
  });

  @override
  State<PhotoPreviewCard> createState() => _PhotoPreviewCardState();
}

class _PhotoPreviewCardState extends State<PhotoPreviewCard> {
  // Logic tải ảnh vẫn nằm trong đây vì nó liên quan trực tiếp đến ảnh preview
  ui.Image? _imageInfo;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  Future<void> _loadImage() async {
    if (widget.imagePath == null) return;
    try {
      final bytes = await File(widget.imagePath!).readAsBytes();
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      if (mounted) {
        setState(() {
          _imageInfo = frame.image;
        });
      }
    } catch (e) {
      debugPrint("Error loading image: $e");
    }
  }

  @override
  void didUpdateWidget(covariant PhotoPreviewCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imagePath != widget.imagePath) {
      _loadImage();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_imageInfo == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final file = (widget.imagePath != null && widget.imagePath!.isNotEmpty)
        ? File(widget.imagePath!)
        : null;
    final hasFile = file != null && file.existsSync();
    final double offset = widget.brightness * 255;

    return Container(
      width: widget.width,
      height: widget.height,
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

                  // Lớp Sticker
                  ...widget.stickers.map((sticker) {
                    return DraggableStickerWidget(
                      key: ValueKey(sticker.id),
                      sticker: sticker,
                      isSelected: widget.selectedSticker?.id == sticker.id,
                      onTap: () => widget.onStickerSelected(sticker),
                      onMatrixChanged: (matrix) {
                        // Gọi callback để EditPhotoPage cập nhật trạng thái
                        widget.onStickerMatrixChanged(sticker, matrix);
                      },
                      onDelete: () => widget.onStickerDeleted(sticker),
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

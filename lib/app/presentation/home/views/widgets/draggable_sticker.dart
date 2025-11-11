import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/sticker.dart';
import 'package:matrix_gesture_detector/matrix_gesture_detector.dart';

class DraggableStickerWidget extends StatefulWidget {
  final Sticker sticker;
  final bool isSelected;
  final VoidCallback onTap;
  final void Function(Matrix4) onMatrixChanged;
  final VoidCallback onDelete;

  const DraggableStickerWidget({
    super.key,
    required this.sticker,
    required this.isSelected,
    required this.onTap,
    required this.onMatrixChanged,
    required this.onDelete,
  });

  @override
  State<DraggableStickerWidget> createState() => _DraggableStickerState();
}

class _DraggableStickerState extends State<DraggableStickerWidget> {
  late Matrix4 _matrix;

  @override
  void initState() {
    super.initState();
    _matrix = widget.sticker.matrix.clone();
  }

  @override
  void didUpdateWidget(covariant DraggableStickerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sticker.matrix != widget.sticker.matrix) {
      _matrix = widget.sticker.matrix.clone();
    }
  }

  void _onMatrixUpdate(Matrix4 matrix, dynamic _, dynamic __, dynamic ___) {
    // Không cần setState ở đây vì MatrixGestureDetector sẽ build lại
    // Tuy nhiên, chúng ta cần cập nhật matrix trong model và gọi callback
    widget.onMatrixChanged(matrix);
  }

  @override
  Widget build(BuildContext context) {
    // Để đảm bảo cập nhật hình ảnh, chúng ta dùng sticker.matrix thay vì _matrix
    // vì sticker.matrix được cập nhật qua callback trong EditPhotoPage.
    // Hoặc giữ lại biến _matrix và cập nhật nó trong didUpdateWidget
    return MatrixGestureDetector(
      onMatrixUpdate: _onMatrixUpdate,
      child: Transform(
        transform: widget.sticker.matrix, // Dùng trực tiếp matrix từ model
        alignment: Alignment.center,
        child: GestureDetector(
          onTap: widget.onTap,
          child: Center(
            // Đặt Center ở đây để sticker có thể được đặt bất cứ đâu
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Text(
                  widget.sticker.emoji,
                  style: TextStyle(
                    fontSize: 60,
                    shadows: widget.isSelected
                        ? [
                            const Shadow(color: Colors.white, blurRadius: 12),
                            const Shadow(
                              color: Colors.black38,
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

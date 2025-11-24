// ignore_for_file: unused_field, unnecessary_underscores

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
    widget.onMatrixChanged(matrix);
  }

  @override
  Widget build(BuildContext context) {
    return MatrixGestureDetector(
      onMatrixUpdate: _onMatrixUpdate,
      child: Transform(
        transform: widget.sticker.matrix,
        alignment: Alignment.center,
        child: GestureDetector(
          onTap: widget.onTap,
          child: Center(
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

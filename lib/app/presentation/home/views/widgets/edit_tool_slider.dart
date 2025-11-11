import 'dart:math';
import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/home/views/edit_photo_page.dart'; // Import EditTool

class EditToolSlider extends StatelessWidget {
  final EditTool activeTool;
  final double brightness;
  final double opacity;
  final double rotation;
  final void Function(double) onBrightnessChanged;
  final void Function(double) onOpacityChanged;
  final void Function(double) onRotationChanged;

  const EditToolSlider({
    super.key,
    required this.activeTool,
    required this.brightness,
    required this.opacity,
    required this.rotation,
    required this.onBrightnessChanged,
    required this.onOpacityChanged,
    required this.onRotationChanged,
  });

  Widget _buildSlider(BuildContext context) {
    switch (activeTool) {
      case EditTool.brightness:
        return Row(
          children: [
            const SizedBox(width: 8),
            const Icon(Icons.brightness_2),
            Expanded(
              child: Slider(
                min: -0.3,
                max: 0.3,
                value: brightness,
                onChanged: onBrightnessChanged,
              ),
            ),
            Text('${(brightness * 100).round()}'),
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
                value: opacity,
                onChanged: onOpacityChanged,
              ),
            ),
            Text('${(opacity * 100).round()}%'),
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
                value: rotation,
                onChanged: onRotationChanged,
              ),
            ),
            Text('${(rotation * 180 / pi).round()}°'),
            const SizedBox(width: 8),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (activeTool == EditTool.none || activeTool == EditTool.sticker) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SliderTheme(
        data: SliderTheme.of(context).copyWith(
          trackHeight: 3,
          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
        ),
        child: _buildSlider(context),
      ),
    );
  }
}

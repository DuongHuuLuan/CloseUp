import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/home/views/helper/camera_provider.dart';
import 'package:provider/provider.dart';

class CameraCard extends StatefulWidget {
  final double height;
  final double width;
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
      cameraProvider.controller?.dispose();
    } else if (state == AppLifecycleState.resumed) {
      cameraProvider.resetCamera();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CameraProvider>(
      builder: (context, cameraProvider, child) {
        if (!cameraProvider.isInitialized ||
            cameraProvider.controller == null) {
          return Container(
            height: widget.height,
            width: widget.width,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(widget.borderRadius),
            ),
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        return Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              child: SizedBox(
                height: widget.height,
                width: widget.width,
                child: CameraPreview(cameraProvider.controller!),
              ),
            ),
            if (widget.overlay != null) widget.overlay!,
          ],
        );
      },
    );
  }
}

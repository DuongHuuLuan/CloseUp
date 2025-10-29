import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraProvider extends ChangeNotifier {
  List<CameraDescription>? _cameras;
  CameraController? _controller;
  bool _isInitialized = false;
  XFile? lastPicture;
  CameraController? get controller => _controller;
  bool get isInitialized => _isInitialized;

  // Khởi tạo camera
  Future<void> initCamera() async {
    _cameras = await availableCameras();
    if (_cameras!.isEmpty) return;

    _controller = CameraController(
      _cameras!.first,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await _controller!.initialize();
    _isInitialized = true;
    notifyListeners(); // <-- rất quan trọng
  }


  Future<void> flipCamera() async {
    if (_cameras == null || _cameras!.length < 2) return;

    final currentIndex = _cameras!.indexOf(_controller!.description);
    final nextIndex = (currentIndex + 1) % _cameras!.length;

    // Dispose controller cũ trước
    await _controller?.dispose();

    final newController = CameraController(
      _cameras![nextIndex],
      ResolutionPreset.medium,
      enableAudio: false, // nếu không cần audio
    );

    try {
      await newController.initialize();
      _controller = newController;
      notifyListeners();
    } catch (e) {
      debugPrint('Flip camera error: $e');
    }
  }

  // Chụp ảnh và trả về file path
  Future<XFile?> takePicture() async {
    if (!_controller!.value.isInitialized || _controller!.value.isTakingPicture)
      return null;

    try {
      final file = await _controller!.takePicture();
      lastPicture = file;
      print('Picture saved at: ${lastPicture?.path}');

      notifyListeners();
      return file;
    } catch (e) {
      debugPrint('Error taking picture: $e');
      return null;
    }
  }

  void setLastPicture(XFile file) {
    lastPicture = file;
    notifyListeners();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void pauseCamera() {
    _controller?.pausePreview();
  }

  void resumeCamera() {
    _controller?.resumePreview();
  }

  Future<void> resetCamera() async {
    await _controller?.dispose(); // dispose cũ
    _controller = null;
    _isInitialized = false;
    notifyListeners();

    await initCamera(); // khởi tạo lại
  }
}

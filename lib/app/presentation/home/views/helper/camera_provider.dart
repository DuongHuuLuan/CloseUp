import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraProvider extends ChangeNotifier {
  List<CameraDescription>? _cameras;
  CameraController? _controller;
  bool _isInitialized = false;
  XFile? lastPicture;

  CameraController? get controller => _controller;
  bool get isInitialized => _isInitialized;
  bool _isFlashOn = false;
  bool get isFlashOn => _isFlashOn;

  bool _isInitializing = false; // tránh init nhiều lần

  // Khởi tạo camera an toàn
  Future<void> initCamera({
    CameraLensDirection dir = CameraLensDirection.back,
  }) async {
    if (_isInitializing) return;
    _isInitializing = true;

    try {
      _cameras ??= await availableCameras();
      if (_cameras!.isEmpty) return;

      // Chọn camera theo direction
      final camera = _cameras!.firstWhere(
        (c) => c.lensDirection == dir,
        orElse: () => _cameras!.first,
      );

      _controller?.dispose();
      _controller = CameraController(
        camera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _controller!.initialize();
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Camera init error: $e');
    } finally {
      _isInitializing = false;
    }
  }

  Future<void> toggleFlash() async {
    if (_controller == null || !_controller!.value.isInitialized) return;
    try {
      _isFlashOn = !_isFlashOn;
      await _controller!.setFlashMode(
        _isFlashOn ? FlashMode.torch : FlashMode.off,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('Flash toggle error: $e');
    }
  }

  Future<void> flipCamera() async {
    if (_cameras == null || _cameras!.length < 2) return;
    final currentIndex = _cameras!.indexOf(_controller!.description);
    final nextIndex = (currentIndex + 1) % _cameras!.length;
    await initCamera(dir: _cameras![nextIndex].lensDirection);
  }

  Future<XFile?> takePicture() async {
    if (_controller == null ||
        !_controller!.value.isInitialized ||
        _controller!.value.isTakingPicture)
      return null;
    try {
      final file = await _controller!.takePicture();
      lastPicture = file;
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

  void pauseCamera() {
    if (_controller?.value.isInitialized ?? false) {
      _controller?.pausePreview();
    }
  }

  void resumeCamera() {
    if (_controller?.value.isInitialized ?? false) {
      _controller?.resumePreview();
    }
  }

  Future<void> resetCamera() async {
    try {
      await _controller?.dispose();
      _controller = null;
      _isInitialized = false;
      await initCamera();
      notifyListeners();
    } catch (e) {
      debugPrint('Camera reset error: $e');
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}

// ignore_for_file: curly_braces_in_flow_control_structures

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

enum CameraStatus { loading, ready, error }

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
  bool get isReady => _status == CameraStatus.ready;

  CameraStatus _status = CameraStatus.loading;
  CameraStatus get status => _status;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> initCamera({
    CameraLensDirection dir = CameraLensDirection.back,
  }) async {
    if (_isInitializing) return;
    _isInitializing = true;

    _status = CameraStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _cameras ??= await availableCameras();
      if (_cameras == null || _cameras!.isEmpty) {
        _status = CameraStatus.error;
        _errorMessage = 'Không tìm thấy camera';
        return;
      }

      final camera = _cameras!.firstWhere(
        (c) => c.lensDirection == dir,
        orElse: () => _cameras!.first,
      );

      // dispose controller cũ
      await _controller?.dispose();

      _controller = CameraController(
        camera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _controller!.initialize();
      _isInitialized = true;
      _status = CameraStatus.ready;
    } catch (e) {
      _status = CameraStatus.error;
      _errorMessage = e.toString();
      debugPrint('Camera init error: $e');
    } finally {
      _isInitializing = false;
      notifyListeners();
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
    if (_isInitializing) return;

    _errorMessage = null;
    _status = CameraStatus.loading;
    notifyListeners();

    try {
      await _controller?.dispose();
      _controller = null;
      _isInitialized = false;

      await initCamera();
    } catch (e) {
      _status = CameraStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
      debugPrint('Camera reset error: $e');
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}

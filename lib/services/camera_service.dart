import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraService {
  static final CameraService _instance = CameraService._internal();

  factory CameraService() {
    return _instance;
  }

  CameraService._internal();

  late CameraController _controller;
  List<CameraDescription> _cameras = [];

  // Getters
  CameraController get controller => _controller;
  List<CameraDescription> get cameras => _cameras;
  bool get isControllerInitialized => _controller.value.isInitialized;

  /// Initialize available cameras
  Future<void> initializeCameras() async {
    try {
      _cameras = await availableCameras();
    } catch (e) {
      debugPrint('Error initializing cameras: $e');
      rethrow;
    }
  }

  /// Request camera permission
  Future<bool> requestCameraPermission() async {
    try {
      if (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS) {
        final status = await Permission.camera.request();
        return status.isGranted;
      }
      // Web atau platform lain
      return true;
    } catch (e) {
      debugPrint('Error requesting camera permission: $e');
      return false;
    }
  }

  /// Initialize camera controller
  Future<void> initializeCamera({int cameraIndex = 0}) async {
    try {
      if (_cameras.isEmpty) {
        throw Exception('No cameras available');
      }

      final camera = _cameras[cameraIndex];
      _controller = CameraController(
        camera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _controller.initialize();
    } catch (e) {
      debugPrint('Error initializing camera controller: $e');
      rethrow;
    }
  }

  /// Take a picture and return the file path
  Future<String?> takePicture() async {
    try {
      if (!_controller.value.isInitialized) {
        throw Exception('Camera not initialized');
      }

      if (_controller.value.isTakingPicture) {
        return null;
      }

      final XFile image = await _controller.takePicture();
      return image.path;
    } catch (e) {
      debugPrint('Error taking picture: $e');
      return null;
    }
  }

  /// Switch camera (front/back)
  Future<void> switchCamera({int cameraIndex = 0}) async {
    try {
      await _controller.dispose();
      await initializeCamera(cameraIndex: cameraIndex);
    } catch (e) {
      debugPrint('Error switching camera: $e');
      rethrow;
    }
  }

  /// Toggle flash
  Future<void> toggleFlash(FlashMode mode) async {
    try {
      await _controller.setFlashMode(mode);
    } catch (e) {
      debugPrint('Error toggling flash: $e');
    }
  }

  /// Dispose camera controller
  Future<void> dispose() async {
    try {
      if (_controller.value.isInitialized) {
        await _controller.dispose();
      }
    } catch (e) {
      debugPrint('Error disposing camera: $e');
    }
  }
}

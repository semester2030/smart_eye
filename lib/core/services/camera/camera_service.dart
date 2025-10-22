import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';

class CameraService {
  static CameraService? _instance;
  static CameraService get instance => _instance ??= CameraService._();

  late List<CameraDescription> cameras;
  CameraController? controller;
  final ImagePicker _picker = ImagePicker();

  CameraService._();

  Future<void> init() async {
    cameras = await availableCameras();
  }

  Future<void> initializeCamera([int cameraIndex = 0]) async {
    if (cameras.isEmpty) return;

    controller = CameraController(
      cameras[cameraIndex],
      ResolutionPreset.high,
      enableAudio: false,
    );

    await controller?.initialize();
  }

  Future<XFile?> takePicture() async {
    if (controller == null || !controller!.value.isInitialized) {
      return null;
    }

    try {
      final XFile file = await controller!.takePicture();
      return file;
    } catch (e) {
      return null;
    }
  }

  Future<XFile?> pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    return image;
  }

  Future<XFile?> pickImageFromCamera() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );
    return photo;
  }

  Future<List<XFile>?> pickMultipleImages() async {
    final List<XFile>? images = await _picker.pickMultiImage(
      imageQuality: 80,
    );
    return images;
  }

  Future<XFile?> pickVideo() async {
    final XFile? video = await _picker.pickVideo(
      source: ImageSource.gallery,
      maxDuration: const Duration(seconds: 60),
    );
    return video;
  }

  Future<void> toggleFlash() async {
    if (controller == null || !controller!.value.isInitialized) return;

    if (controller!.value.flashMode == FlashMode.off) {
      await controller!.setFlashMode(FlashMode.torch);
    } else {
      await controller!.setFlashMode(FlashMode.off);
    }
  }

  Future<void> switchCamera() async {
    if (controller == null || !controller!.value.isInitialized) return;

    final int currentCameraIndex = cameras.indexOf(controller!.description);
    final int newCameraIndex = (currentCameraIndex + 1) % cameras.length;

    await controller!.dispose();
    await initializeCamera(newCameraIndex);
  }

  void dispose() {
    controller?.dispose();
  }

  bool get isInitialized => controller?.value.isInitialized ?? false;
  
  bool get isRecording => controller?.value.isRecordingVideo ?? false;

  Future<double> getMaxZoomLevel() async {
    if (controller == null || !controller!.value.isInitialized) return 1.0;
    return await controller!.getMaxZoomLevel();
  }
  
  Future<double> getMinZoomLevel() async {
    if (controller == null || !controller!.value.isInitialized) return 1.0;
    return await controller!.getMinZoomLevel();
  }

  Future<void> setZoomLevel(double zoom) async {
    if (controller == null || !controller!.value.isInitialized) return;

    try {
      final maxZoom = await controller!.getMaxZoomLevel();
      final minZoom = await controller!.getMinZoomLevel();

      // Ensure zoom is within bounds
      zoom = zoom.clamp(minZoom, maxZoom);
      
      await controller!.setZoomLevel(zoom);
    } catch (e) {
      debugPrint('Error setting zoom level: $e');
    }
  }

  Future<void> pausePreview() async {
    if (controller == null || !controller!.value.isInitialized) return;
    await controller!.pausePreview();
  }

  Future<void> resumePreview() async {
    if (controller == null || !controller!.value.isInitialized) return;
    await controller!.resumePreview();
  }
} 

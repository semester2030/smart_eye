import 'package:equatable/equatable.dart';

/// Camera configuration entity
/// كيان إعدادات الكاميرا
class CameraConfigEntity extends Equatable {
  final String cameraId;
  final int resolution; // e.g., 1080, 720
  final int frameRate; // FPS
  final int bitrate; // kbps
  final String codec; // H.264, H.265, MJPEG
  final bool nightVision;
  final bool motionDetection;
  final int motionSensitivity; // 0-100
  final bool audioEnabled;
  final String? recordingSchedule;
  final int recordingQuality; // 0-100
  final bool cloudStorage;
  final bool localStorage;
  final int storageRetentionDays;
  final Map<String, dynamic>? advancedSettings;

  const CameraConfigEntity({
    required this.cameraId,
    this.resolution = 1080,
    this.frameRate = 30,
    this.bitrate = 4096,
    this.codec = 'H.264',
    this.nightVision = true,
    this.motionDetection = true,
    this.motionSensitivity = 50,
    this.audioEnabled = false,
    this.recordingSchedule,
    this.recordingQuality = 80,
    this.cloudStorage = false,
    this.localStorage = true,
    this.storageRetentionDays = 7,
    this.advancedSettings,
  });

  @override
  List<Object?> get props => [
        cameraId,
        resolution,
        frameRate,
        bitrate,
        codec,
        nightVision,
        motionDetection,
        motionSensitivity,
        audioEnabled,
        recordingSchedule,
        recordingQuality,
        cloudStorage,
        localStorage,
        storageRetentionDays,
        advancedSettings,
      ];
}


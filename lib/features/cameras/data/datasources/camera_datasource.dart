import '../models/camera_model.dart';

/// Camera data source interface
/// واجهة مصدر بيانات الكاميرات
abstract class CameraDataSource {
  Future<List<CameraModel>> getCameras(String branchId);
  Future<CameraModel> getCameraById(String id);
  Future<CameraModel> addCamera(CameraModel camera);
  Future<CameraModel> updateCamera(CameraModel camera);
  Future<void> deleteCamera(String id);
  Future<List<CameraModel>> discoverCameras();
  Future<bool> testConnection(String ipAddress, int port);
  Future<String> getStreamUrl(String cameraId);
  Future<String> getSnapshot(String cameraId);
}

/// Camera data source implementation
/// تنفيذ مصدر بيانات الكاميرات
class CameraDataSourceImpl implements CameraDataSource {
  @override
  Future<List<CameraModel>> getCameras(String branchId) async {
    // محاكاة تأخير الشبكة
    await Future.delayed(const Duration(seconds: 1));

    // بيانات وهمية
    return [
      CameraModel(
        id: 'cam_001',
        name: 'كاميرا المطبخ 1',
        ipAddress: '192.168.1.100',
        port: 554,
        username: 'admin',
        type: 'dome',
        status: 'active',
        manufacturer: 'Hikvision',
        model: 'DS-2CD2043G0-I',
        firmwareVersion: 'V5.6.3',
        restaurantId: 'rest_001',
        branchId: branchId,
        location: 'المطبخ الرئيسي',
        isRecording: true,
        isOnline: true,
        lastSeen: DateTime.now(),
        streamUrl: 'rtsp://192.168.1.100:554/stream1',
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
      ),
      CameraModel(
        id: 'cam_002',
        name: 'كاميرا صالة الطعام',
        ipAddress: '192.168.1.101',
        port: 554,
        username: 'admin',
        type: 'bullet',
        status: 'active',
        manufacturer: 'Dahua',
        model: 'IPC-HFW5231E-Z5E',
        firmwareVersion: 'V2.800.0000',
        restaurantId: 'rest_001',
        branchId: branchId,
        location: 'صالة الطعام',
        isRecording: true,
        isOnline: true,
        lastSeen: DateTime.now(),
        streamUrl: 'rtsp://192.168.1.101:554/cam/realmonitor',
        createdAt: DateTime.now().subtract(const Duration(days: 25)),
      ),
    ];
  }

  @override
  Future<CameraModel> getCameraById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return CameraModel(
      id: id,
      name: 'كاميرا المطبخ 1',
      ipAddress: '192.168.1.100',
      port: 554,
      username: 'admin',
      type: 'dome',
      status: 'active',
      manufacturer: 'Hikvision',
      model: 'DS-2CD2043G0-I',
      restaurantId: 'rest_001',
      branchId: 'branch_001',
      isRecording: true,
      isOnline: true,
      lastSeen: DateTime.now(),
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    );
  }

  @override
  Future<CameraModel> addCamera(CameraModel camera) async {
    await Future.delayed(const Duration(seconds: 1));
    return camera;
  }

  @override
  Future<CameraModel> updateCamera(CameraModel camera) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return camera;
  }

  @override
  Future<void> deleteCamera(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Future<List<CameraModel>> discoverCameras() async {
    // محاكاة عملية البحث في الشبكة
    await Future.delayed(const Duration(seconds: 2));

    return [
      CameraModel(
        id: 'discovered_001',
        name: 'كاميرا غير معروفة',
        ipAddress: '192.168.1.150',
        port: 554,
        username: 'admin',
        type: 'ip',
        status: 'inactive',
        manufacturer: 'Hikvision',
        model: 'DS-2CD2143G0-I',
        restaurantId: '',
        branchId: '',
        isRecording: false,
        isOnline: true,
        lastSeen: DateTime.now(),
        createdAt: DateTime.now(),
      ),
    ];
  }

  @override
  Future<bool> testConnection(String ipAddress, int port) async {
    await Future.delayed(const Duration(seconds: 1));
    // محاكاة اختبار الاتصال
    return true;
  }

  @override
  Future<String> getStreamUrl(String cameraId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return 'rtsp://192.168.1.100:554/stream1';
  }

  @override
  Future<String> getSnapshot(String cameraId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return 'http://192.168.1.100/snapshot.jpg';
  }
}


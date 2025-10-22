import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/smart_eye_logo.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/camera_entity.dart';
import '../bloc/camera_bloc.dart' as cameras_feature;
import '../bloc/camera_event.dart';
import '../bloc/camera_state.dart';
import 'camera_add_page.dart';
import 'camera_roi_page.dart';
import 'camera_rules_page.dart';

/// Camera List Page
/// صفحة قائمة الكاميرات - إدارة كاميرات الفرع
class CameraListPage extends StatefulWidget {
  final String restaurantId;
  final String branchId;
  final String branchName;

  const CameraListPage({
    super.key,
    required this.restaurantId,
    required this.branchId,
    required this.branchName,
  });

  @override
  State<CameraListPage> createState() => _CameraListPageState();
}

class _CameraListPageState extends State<CameraListPage> {
  late cameras_feature.CameraBloc _cameraBloc;

  @override
  void initState() {
    super.initState();
    _cameraBloc = sl<cameras_feature.CameraBloc>();
    _loadCameras();
  }

  void _loadCameras() {
    _cameraBloc.add(LoadCamerasEvent(widget.branchId));
  }

  @override
  void dispose() {
    _cameraBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cameraBloc,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SmartEyeLogoAppBar(),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('إدارة الكاميرات'),
                    Text(
                      widget.branchName,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: _loadCameras,
              icon: const Icon(Icons.refresh),
              tooltip: 'تحديث',
            ),
          ],
        ),
        body: BlocConsumer<cameras_feature.CameraBloc, CameraState>(
          listener: (context, state) {
            if (state is CameraDeleted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.white),
                      SizedBox(width: 8),
                      Text('تم حذف الكاميرا بنجاح'),
                    ],
                  ),
                  backgroundColor: Colors.green,
                ),
              );
              _loadCameras();
            } else if (state is CameraError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.white),
                      const SizedBox(width: 8),
                      Expanded(child: Text(state.message)),
                    ],
                  ),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is CameraOperationInProgress) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is CamerasLoaded) {
              final cameras = state.cameras;

              if (cameras.isEmpty) {
                return _buildEmptyState();
              }

              return RefreshIndicator(
                onRefresh: () async => _loadCameras(),
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: cameras.length,
                  itemBuilder: (context, index) {
                    return _buildCameraCard(context, cameras[index]);
                  },
                ),
              );
            }

            if (state is CameraError) {
              return _buildErrorState(state.message);
            }

            return _buildEmptyState();
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _navigateToAddCamera(),
          icon: const Icon(Icons.add),
          label: const Text('إضافة كاميرا'),
        ),
      ),
    );
  }

  Widget _buildCameraCard(BuildContext context, CameraEntity camera) {
    final isOnline = camera.isOnline;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isOnline ? Colors.green.shade50 : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.videocam,
            color: isOnline ? Colors.green : Colors.grey,
          ),
        ),
        title: Text(
          camera.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  isOnline ? Icons.circle : Icons.circle_outlined,
                  size: 12,
                  color: isOnline ? Colors.green : Colors.grey,
                ),
                const SizedBox(width: 4),
                Text(
                  isOnline ? 'متصلة' : 'غير متصلة',
                  style: TextStyle(
                    color: isOnline ? Colors.green : Colors.grey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(Icons.computer, size: 12, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  '${camera.ipAddress}:${camera.port}',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            if (camera.manufacturer != null || camera.model != null) ...[
              const SizedBox(height: 4),
              Text(
                '${camera.manufacturer ?? ''} ${camera.model ?? ''}'.trim(),
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildInfoRow('النوع', _getCameraTypeLabel(camera.type)),
                if (camera.location != null)
                  _buildInfoRow('الموقع', camera.location!),
                _buildInfoRow(
                  'آخر اتصال',
                  camera.lastSeen != null
                      ? _formatDateTime(camera.lastSeen!)
                      : 'غير معروف',
                ),
                const Divider(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _navigateToROIPage(camera),
                        icon: const Icon(Icons.crop_free, size: 18),
                        label: const Text('مناطق الاهتمام'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _navigateToRulesPage(camera),
                        icon: const Icon(Icons.rule, size: 18),
                        label: const Text('القواعد'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _editCamera(camera),
                        icon: const Icon(Icons.edit, size: 18),
                        label: const Text('تعديل'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _confirmDeleteCamera(context, camera),
                        icon: const Icon(Icons.delete, size: 18, color: Colors.red),
                        label: const Text(
                          'حذف',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.videocam_off,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            'لا توجد كاميرات',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'ابدأ بإضافة أول كاميرا للفرع',
            style: TextStyle(
              color: Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => _navigateToAddCamera(),
            icon: const Icon(Icons.add),
            label: const Text('إضافة كاميرا'),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 80,
            color: Colors.red.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            'حدث خطأ',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.red.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _loadCameras,
            icon: const Icon(Icons.refresh),
            label: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }

  void _navigateToAddCamera() async {
    final result = await Navigator.push<CameraEntity>(
      context,
      MaterialPageRoute(
        builder: (context) => CameraAddPage(
          restaurantId: widget.restaurantId,
          branchId: widget.branchId,
        ),
      ),
    );

    if (result != null) {
      _loadCameras();
    }
  }

  void _navigateToROIPage(CameraEntity camera) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CameraROIPage(camera: camera),
      ),
    );
  }

  void _navigateToRulesPage(CameraEntity camera) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CameraRulesPage(camera: camera),
      ),
    );
  }

  void _editCamera(CameraEntity camera) {
    // TODO: Navigate to edit page
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ميزة التعديل قريبًا')),
    );
  }

  void _confirmDeleteCamera(BuildContext context, CameraEntity camera) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: Text(
          'هل أنت متأكد من حذف الكاميرا "${camera.name}"؟\n\nسيتم حذف جميع الإعدادات والقواعد المرتبطة بها.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _cameraBloc.add(DeleteCameraEvent(camera.id));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  String _getCameraTypeLabel(CameraType type) {
    switch (type) {
      case CameraType.dome:
        return 'Dome (قبة)';
      case CameraType.bullet:
        return 'Bullet (أسطوانية)';
      case CameraType.ptz:
        return 'PTZ (متحركة)';
      case CameraType.ip:
        return 'IP (شبكية)';
      case CameraType.analog:
        return 'Analog (تناظرية)';
      case CameraType.fisheye:
        return 'Fisheye (عين السمكة)';
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'الآن';
    } else if (difference.inMinutes < 60) {
      return 'منذ ${difference.inMinutes} دقيقة';
    } else if (difference.inHours < 24) {
      return 'منذ ${difference.inHours} ساعة';
    } else {
      return 'منذ ${difference.inDays} يوم';
    }
  }
}


import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';

/// Camera Discovery Page
/// صفحة اكتشاف الكاميرات
class CameraDiscoveryPage extends StatefulWidget {
  const CameraDiscoveryPage({super.key});

  @override
  State<CameraDiscoveryPage> createState() => _CameraDiscoveryPageState();
}

class _CameraDiscoveryPageState extends State<CameraDiscoveryPage> {
  bool _isScanning = false;
  final List<DiscoveredCamera> _discoveredCameras = [];

  void _startScan() {
    setState(() {
      _isScanning = true;
      _discoveredCameras.clear();
    });

    // Simulate camera discovery
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _discoveredCameras.addAll([
            DiscoveredCamera(
              ip: '192.168.1.100',
              name: 'كاميرا المطبخ 1',
              manufacturer: 'Hikvision',
              model: 'DS-2CD2043G0-I',
            ),
            DiscoveredCamera(
              ip: '192.168.1.101',
              name: 'كاميرا صالة الطعام',
              manufacturer: 'Dahua',
              model: 'IPC-HFW5231E-Z5E',
            ),
          ]);
          _isScanning = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اكتشاف الكاميرات'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildScanButton(),
            const SizedBox(height: 24),
            if (_isScanning) _buildScanningIndicator(),
            if (!_isScanning && _discoveredCameras.isEmpty)
              _buildEmptyState(),
            if (_discoveredCameras.isNotEmpty) _buildCameraList(),
          ],
        ),
      ),
    );
  }

  Widget _buildScanButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _isScanning ? null : _startScan,
        icon: const Icon(Icons.search),
        label: const Text('بدء البحث'),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  Widget _buildScanningIndicator() {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'جاري البحث عن الكاميرات...',
              style: AppTextStyles.bodyLargeStyle,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.videocam_off,
              size: 64,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 16),
            Text(
              'لم يتم العثور على كاميرات',
              style: AppTextStyles.bodyLargeStyle.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'اضغط على "بدء البحث" للبحث عن الكاميرات في الشبكة',
              style: AppTextStyles.bodySmallStyle.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraList() {
    return Expanded(
      child: ListView.builder(
        itemCount: _discoveredCameras.length,
        itemBuilder: (context, index) {
          final camera = _discoveredCameras[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.primary,
                child: const Icon(Icons.videocam, color: Colors.white),
              ),
              title: Text(
                camera.name,
                style: AppTextStyles.bodyLargeStyle.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text('IP: ${camera.ip}'),
                  Text('${camera.manufacturer} - ${camera.model}'),
                ],
              ),
              trailing: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('تم إضافة ${camera.name}'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                child: const Text('إضافة'),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Discovered camera model
/// نموذج الكاميرا المكتشفة
class DiscoveredCamera {
  final String ip;
  final String name;
  final String manufacturer;
  final String model;

  DiscoveredCamera({
    required this.ip,
    required this.name,
    required this.manufacturer,
    required this.model,
  });
}


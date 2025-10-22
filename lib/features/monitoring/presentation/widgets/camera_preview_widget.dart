import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class CameraPreviewWidget extends StatelessWidget {
  final bool isActive;
  final String cameraName;

  const CameraPreviewWidget({
    Key? key,
    required this.isActive,
    required this.cameraName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? AppTheme.successColor : AppTheme.errorColor,
          width: 2,
        ),
      ),
      child: Stack(
        children: [
          // Camera Preview
          Center(
            child: isActive
                ? const Icon(
                    Icons.videocam,
                    color: Colors.white,
                    size: 48,
                  )
                : const Icon(
                    Icons.videocam_off,
                    color: Colors.white54,
                    size: 48,
                  ),
          ),

          // Camera Name Overlay
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
              ),
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: isActive ? AppTheme.successColor : AppTheme.errorColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    cameraName,
                    style: AppTheme.bodyMedium.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
} 
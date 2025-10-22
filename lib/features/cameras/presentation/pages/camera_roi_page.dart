import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../domain/entities/camera_entity.dart';

/// Camera ROI (Region of Interest) Configuration Page
/// صفحة تحديد مناطق الاهتمام والخصوصية
class CameraROIPage extends StatefulWidget {
  final CameraEntity camera;

  const CameraROIPage({
    super.key,
    required this.camera,
  });

  @override
  State<CameraROIPage> createState() => _CameraROIPageState();
}

class _CameraROIPageState extends State<CameraROIPage> {
  // ROI Types
  ROIType _currentROIType = ROIType.analyse;

  // Current drawing polygon
  List<Offset> _currentPolygon = [];

  // Saved polygons
  List<ROIPolygon> _savedPolygons = [];

  // Can save flag
  bool _canSave = false;

  // Dummy camera frame size (يمكن استبداله بحجم الصورة الفعلي)
  final Size _frameSize = const Size(640, 480);

  @override
  void initState() {
    super.initState();
    _loadSavedROIs();
  }

  void _loadSavedROIs() {
    // TODO: Load from Firestore
    // Dummy data for demonstration
    setState(() {
      _savedPolygons = [
        // ROIPolygon(
        //   type: ROIType.analyse,
        //   points: [
        //     Offset(0.2, 0.3),
        //     Offset(0.8, 0.3),
        //     Offset(0.8, 0.7),
        //     Offset(0.2, 0.7),
        //   ],
        // ),
      ];
      _updateCanSave();
    });
  }

  void _updateCanSave() {
    // شروط الحفظ:
    // 1. المضلع الحالي يحتوي على 3 نقاط على الأقل
    // 2. يوجد مضلع Analyse واحد على الأقل
    final hasAnalyseZone = _savedPolygons.any((p) => p.type == ROIType.analyse) ||
        (_currentPolygon.length >= 3 && _currentROIType == ROIType.analyse);

    setState(() {
      _canSave = hasAnalyseZone;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('مناطق الاهتمام'),
            Text(
              widget.camera.name,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _canSave ? _saveROI : null,
            icon: const Icon(Icons.save),
            tooltip: 'حفظ',
          ),
        ],
      ),
      body: Column(
        children: [
          // Type selector
          _buildTypeSelector(),

          // Drawing area
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: GestureDetector(
                  onTapDown: (details) => _addPoint(details.localPosition),
                  child: CustomPaint(
                    painter: ROIPainter(
                      currentPolygon: _currentPolygon,
                      currentType: _currentROIType,
                      savedPolygons: _savedPolygons,
                    ),
                    child: Container(),
                  ),
                ),
              ),
            ),
          ),

          // Instructions and Actions
          _buildControlPanel(),
        ],
      ),
    );
  }

  Widget _buildTypeSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'نوع المنطقة:',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.3),
                          border: Border.all(color: Colors.green, width: 2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('منطقة تحليل'),
                    ],
                  ),
                  selected: _currentROIType == ROIType.analyse,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() => _currentROIType = ROIType.analyse);
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ChoiceChip(
                  label: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.3),
                          border: Border.all(color: Colors.red, width: 2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('منطقة خصوصية'),
                    ],
                  ),
                  selected: _currentROIType == ROIType.privacy,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() => _currentROIType = ROIType.privacy);
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControlPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Current polygon info
          if (_currentPolygon.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: _currentROIType == ROIType.analyse
                    ? Colors.green.shade50
                    : Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _currentROIType == ROIType.analyse
                      ? Colors.green.shade200
                      : Colors.red.shade200,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.auto_graph,
                    color: _currentROIType == ROIType.analyse
                        ? Colors.green
                        : Colors.red,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'المضلع الحالي: ${_currentPolygon.length} نقطة',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: _currentROIType == ROIType.analyse
                            ? Colors.green.shade900
                            : Colors.red.shade900,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // Instructions
          Text(
            _currentPolygon.isEmpty
                ? 'اضغط على الشاشة لإضافة نقاط المضلع (3 نقاط على الأقل)'
                : _currentPolygon.length < 3
                    ? 'أضف ${3 - _currentPolygon.length} نقطة إضافية على الأقل'
                    : 'اضغط "إنهاء المضلع" لحفظ المنطقة الحالية',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 12),

          // Action buttons
          Row(
            children: [
              // Undo last point
              if (_currentPolygon.isNotEmpty)
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _undoLastPoint,
                    icon: const Icon(Icons.undo, size: 18),
                    label: const Text('تراجع'),
                  ),
                ),
              if (_currentPolygon.isNotEmpty) const SizedBox(width: 8),

              // Finish current polygon
              if (_currentPolygon.length >= 3)
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _finishCurrentPolygon,
                    icon: const Icon(Icons.check, size: 18),
                    label: const Text('إنهاء المضلع'),
                  ),
                ),
              if (_currentPolygon.length >= 3) const SizedBox(width: 8),

              // Clear all
              if (_currentPolygon.isNotEmpty || _savedPolygons.isNotEmpty)
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _clearAll,
                    icon: const Icon(Icons.delete_sweep, size: 18, color: Colors.red),
                    label: const Text(
                      'مسح الكل',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
            ],
          ),

          // Validation message
          if (!_canSave && _savedPolygons.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.orange.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber, color: Colors.orange.shade700, size: 18),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'يجب وجود منطقة تحليل واحدة على الأقل',
                        style: TextStyle(fontSize: 12),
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

  void _addPoint(Offset position) {
    setState(() {
      _currentPolygon.add(position);
      _updateCanSave();
    });
  }

  void _undoLastPoint() {
    setState(() {
      if (_currentPolygon.isNotEmpty) {
        _currentPolygon.removeLast();
        _updateCanSave();
      }
    });
  }

  void _finishCurrentPolygon() {
    if (_currentPolygon.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يجب إضافة 3 نقاط على الأقل'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _savedPolygons.add(ROIPolygon(
        type: _currentROIType,
        points: List.from(_currentPolygon),
      ));
      _currentPolygon.clear();
      _updateCanSave();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              'تم إضافة ${_currentROIType == ROIType.analyse ? 'منطقة التحليل' : 'منطقة الخصوصية'}',
            ),
          ],
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _clearAll() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد المسح'),
        content: const Text('هل تريد مسح جميع المناطق المحددة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentPolygon.clear();
                _savedPolygons.clear();
                _updateCanSave();
              });
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('مسح الكل'),
          ),
        ],
      ),
    );
  }

  void _saveROI() {
    if (!_canSave) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يجب وجود منطقة تحليل واحدة على الأقل'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Convert pixels to normalized coordinates (0-1)
    final normalizedPolygons = _savedPolygons.map((polygon) {
      return ROIPolygon(
        type: polygon.type,
        points: polygon.points.map((point) {
          return Offset(
            point.dx / _frameSize.width,
            point.dy / _frameSize.height,
          );
        }).toList(),
      );
    }).toList();

    // TODO: Save to Firestore
    // await _cameraRepository.saveROI(widget.camera.id, normalizedPolygons);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 8),
            Text('تم حفظ مناطق الاهتمام بنجاح'),
          ],
        ),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }
}

// ROI Type Enum
enum ROIType {
  analyse, // منطقة تحليل
  privacy, // منطقة خصوصية (mask)
}

// ROI Polygon Model
class ROIPolygon {
  final ROIType type;
  final List<Offset> points;

  ROIPolygon({
    required this.type,
    required this.points,
  });
}

// Custom Painter for ROI
class ROIPainter extends CustomPainter {
  final List<Offset> currentPolygon;
  final ROIType currentType;
  final List<ROIPolygon> savedPolygons;

  ROIPainter({
    required this.currentPolygon,
    required this.currentType,
    required this.savedPolygons,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Draw camera frame placeholder
    final framePaint = Paint()
      ..color = Colors.grey.shade200
      ..style = PaintingStyle.fill;
    canvas.drawRect(Offset.zero & size, framePaint);

    // Draw grid
    _drawGrid(canvas, size);

    // Draw saved polygons
    for (final polygon in savedPolygons) {
      _drawPolygon(
        canvas,
        polygon.points,
        polygon.type == ROIType.analyse ? Colors.green : Colors.red,
        true,
      );
    }

    // Draw current polygon
    if (currentPolygon.isNotEmpty) {
      _drawPolygon(
        canvas,
        currentPolygon,
        currentType == ROIType.analyse ? Colors.green : Colors.red,
        false,
      );
    }
  }

  void _drawGrid(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 0.5;

    // Vertical lines
    for (int i = 1; i < 4; i++) {
      final x = size.width * i / 4;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }

    // Horizontal lines
    for (int i = 1; i < 3; i++) {
      final y = size.height * i / 3;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  void _drawPolygon(Canvas canvas, List<Offset> points, Color color, bool filled) {
    if (points.isEmpty) return;

    // Draw fill
    if (filled && points.length >= 3) {
      final fillPaint = Paint()
        ..color = color.withOpacity(0.2)
        ..style = PaintingStyle.fill;

      final path = Path()..moveTo(points.first.dx, points.first.dy);
      for (int i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }
      path.close();
      canvas.drawPath(path, fillPaint);
    }

    // Draw lines
    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(points[i], points[i + 1], linePaint);
    }

    // Close polygon if filled
    if (filled && points.length >= 3) {
      canvas.drawLine(points.last, points.first, linePaint);
    }

    // Draw points
    final pointPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final pointBorderPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    for (final point in points) {
      canvas.drawCircle(point, 6, pointBorderPaint);
      canvas.drawCircle(point, 5, pointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant ROIPainter oldDelegate) {
    return oldDelegate.currentPolygon != currentPolygon ||
        oldDelegate.savedPolygons != savedPolygons ||
        oldDelegate.currentType != currentType;
  }
}


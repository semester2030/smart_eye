import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../domain/entities/camera_entity.dart';

/// Camera Rules Configuration Page
/// صفحة إعدادات قواعد التنبيه
class CameraRulesPage extends StatefulWidget {
  final CameraEntity camera;

  const CameraRulesPage({
    super.key,
    required this.camera,
  });

  @override
  State<CameraRulesPage> createState() => _CameraRulesPageState();
}

class _CameraRulesPageState extends State<CameraRulesPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // PPE Rules
  final _ppeDurationController = TextEditingController(text: '8');
  final _ppeConfidenceController = TextEditingController(text: '0.6');
  final _ppeCooldownController = TextEditingController(text: '180');
  bool _ppeEnabled = true;

  // Queue Rules
  final _queueCountController = TextEditingController(text: '6');
  final _queueDurationController = TextEditingController(text: '60');
  final _queueCooldownController = TextEditingController(text: '180');
  bool _queueEnabled = true;

  // Safety Rules (Coming Soon)
  bool _safetyEnabled = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadSavedRules();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _ppeDurationController.dispose();
    _ppeConfidenceController.dispose();
    _ppeCooldownController.dispose();
    _queueCountController.dispose();
    _queueDurationController.dispose();
    _queueCooldownController.dispose();
    super.dispose();
  }

  void _loadSavedRules() {
    // TODO: Load from Firestore
    // For now, using default values
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('قواعد التنبيه'),
            Text(
              widget.camera.name,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'معدات الوقاية', icon: Icon(Icons.security, size: 20)),
            Tab(text: 'الطوابير', icon: Icon(Icons.people, size: 20)),
            Tab(text: 'السلامة', icon: Icon(Icons.warning, size: 20)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _saveRules,
            icon: const Icon(Icons.save),
            tooltip: 'حفظ',
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPPETab(),
          _buildQueueTab(),
          _buildSafetyTab(),
        ],
      ),
    );
  }

  Widget _buildPPETab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Enable toggle
          _buildEnableCard(
            title: 'تفعيل قواعد معدات الوقاية الشخصية',
            subtitle: 'تنبيه عند عدم ارتداء القفازات أو القبعات',
            enabled: _ppeEnabled,
            onChanged: (value) => setState(() => _ppeEnabled = value),
          ),

          const SizedBox(height: 16),

          // Rules settings
          if (_ppeEnabled) ...[
            _buildSectionHeader('الإعدادات'),
            const SizedBox(height: 12),

            _buildRuleCard(
              title: 'الحد الأدنى للمدة',
              subtitle: 'مدة المخالفة قبل إطلاق التنبيه (بالثواني)',
              controller: _ppeDurationController,
              suffix: 'ثانية',
              min: 3,
              max: 60,
              icon: Icons.timer,
            ),

            const SizedBox(height: 12),

            _buildRuleCard(
              title: 'عتبة الثقة',
              subtitle: 'مستوى الثقة المطلوب للكشف (0.4 - 1.0)',
              controller: _ppeConfidenceController,
              suffix: '',
              min: 0.4,
              max: 1.0,
              isDecimal: true,
              icon: Icons.precision_manufacturing,
            ),

            const SizedBox(height: 12),

            _buildRuleCard(
              title: 'زمن التهدئة',
              subtitle: 'الوقت قبل السماح بتنبيه جديد (بالثواني)',
              controller: _ppeCooldownController,
              suffix: 'ثانية',
              min: 30,
              max: 600,
              icon: Icons.snooze,
            ),

            const SizedBox(height: 16),

            // Info box
            _buildInfoBox(
              'القيم الافتراضية للمطاعم:\n'
              '• المدة: 8 ثوانٍ\n'
              '• الثقة: 0.6 (60%)\n'
              '• التهدئة: 180 ثانية (3 دقائق)',
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildQueueTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Enable toggle
          _buildEnableCard(
            title: 'تفعيل قواعد مراقبة الطوابير',
            subtitle: 'تنبيه عند تجاوز عدد معين من الأشخاص في الطابور',
            enabled: _queueEnabled,
            onChanged: (value) => setState(() => _queueEnabled = value),
          ),

          const SizedBox(height: 16),

          // Rules settings
          if (_queueEnabled) ...[
            _buildSectionHeader('الإعدادات'),
            const SizedBox(height: 12),

            _buildRuleCard(
              title: 'الحد الأقصى للعدد',
              subtitle: 'عدد الأشخاص المسموح به في الطابور',
              controller: _queueCountController,
              suffix: 'شخص',
              min: 3,
              max: 20,
              icon: Icons.people,
            ),

            const SizedBox(height: 12),

            _buildRuleCard(
              title: 'الحد الأدنى للمدة',
              subtitle: 'مدة تجاوز العدد قبل إطلاق التنبيه (بالثواني)',
              controller: _queueDurationController,
              suffix: 'ثانية',
              min: 10,
              max: 300,
              icon: Icons.timer,
            ),

            const SizedBox(height: 12),

            _buildRuleCard(
              title: 'زمن التهدئة',
              subtitle: 'الوقت قبل السماح بتنبيه جديد (بالثواني)',
              controller: _queueCooldownController,
              suffix: 'ثانية',
              min: 30,
              max: 600,
              icon: Icons.snooze,
            ),

            const SizedBox(height: 16),

            // Info box
            _buildInfoBox(
              'القيم الافتراضية للمطاعم:\n'
              '• العدد: 6 أشخاص\n'
              '• المدة: 60 ثانية (دقيقة واحدة)\n'
              '• التهدئة: 180 ثانية (3 دقائق)',
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSafetyTab() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.construction,
              size: 80,
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 16),
            Text(
              'قواعد السلامة',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'هذه الميزة قيد التطوير\nستكون متاحة قريبًا',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnableCard({
    required String title,
    required String subtitle,
    required bool enabled,
    required ValueChanged<bool> onChanged,
  }) {
    return Card(
      child: SwitchListTile(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        value: enabled,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildRuleCard({
    required String title,
    required String subtitle,
    required TextEditingController controller,
    required String suffix,
    required double min,
    required double max,
    bool isDecimal = false,
    required IconData icon,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: Colors.blue),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: isDecimal,
                    ),
                    inputFormatters: [
                      if (!isDecimal)
                        FilteringTextInputFormatter.digitsOnly
                      else
                        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                    ],
                    decoration: InputDecoration(
                      suffixText: suffix,
                      border: const OutlineInputBorder(),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  children: [
                    IconButton(
                      onPressed: () => _incrementValue(controller, max, isDecimal),
                      icon: const Icon(Icons.add),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.blue.shade50,
                      ),
                    ),
                    IconButton(
                      onPressed: () => _decrementValue(controller, min, isDecimal),
                      icon: const Icon(Icons.remove),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.grey.shade100,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'القيمة المسموحة: ${min.toString()} - ${max.toString()} $suffix',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoBox(String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: Colors.blue.shade700, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: Colors.blue.shade900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _incrementValue(TextEditingController controller, double max, bool isDecimal) {
    final current = double.tryParse(controller.text) ?? 0;
    final step = isDecimal ? 0.1 : 1.0;
    final newValue = (current + step).clamp(0, max);
    controller.text = isDecimal ? newValue.toStringAsFixed(1) : newValue.toInt().toString();
  }

  void _decrementValue(TextEditingController controller, double min, bool isDecimal) {
    final current = double.tryParse(controller.text) ?? 0;
    final step = isDecimal ? 0.1 : 1.0;
    final newValue = (current - step).clamp(min, double.infinity);
    controller.text = isDecimal ? newValue.toStringAsFixed(1) : newValue.toInt().toString();
  }

  void _saveRules() {
    // Validation
    final errors = <String>[];

    if (_ppeEnabled) {
      final ppeDuration = double.tryParse(_ppeDurationController.text) ?? 0;
      final ppeConfidence = double.tryParse(_ppeConfidenceController.text) ?? 0;
      final ppeCooldown = double.tryParse(_ppeCooldownController.text) ?? 0;

      if (ppeDuration < 3) errors.add('مدة PPE يجب أن تكون 3 ثوانٍ على الأقل');
      if (ppeConfidence < 0.4) errors.add('عتبة الثقة يجب أن تكون 0.4 على الأقل');
      if (ppeCooldown < 30) errors.add('زمن التهدئة يجب أن يكون 30 ثانية على الأقل');
    }

    if (_queueEnabled) {
      final queueCount = int.tryParse(_queueCountController.text) ?? 0;
      final queueDuration = double.tryParse(_queueDurationController.text) ?? 0;
      final queueCooldown = double.tryParse(_queueCooldownController.text) ?? 0;

      if (queueCount < 3) errors.add('عدد الطابور يجب أن يكون 3 أشخاص على الأقل');
      if (queueDuration < 10) errors.add('مدة الطابور يجب أن تكون 10 ثوانٍ على الأقل');
      if (queueCooldown < 30) errors.add('زمن التهدئة يجب أن يكون 30 ثانية على الأقل');
    }

    if (errors.isNotEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('أخطاء في الإدخال'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: errors.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(e)),
                ],
              ),
            )).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('حسناً'),
            ),
          ],
        ),
      );
      return;
    }

    // Prepare rules data
    final rulesData = {
      'ppe': {
        'enabled': _ppeEnabled,
        'duration': double.tryParse(_ppeDurationController.text) ?? 8,
        'confidence': double.tryParse(_ppeConfidenceController.text) ?? 0.6,
        'cooldown': double.tryParse(_ppeCooldownController.text) ?? 180,
      },
      'queue': {
        'enabled': _queueEnabled,
        'count': int.tryParse(_queueCountController.text) ?? 6,
        'duration': double.tryParse(_queueDurationController.text) ?? 60,
        'cooldown': double.tryParse(_queueCooldownController.text) ?? 180,
      },
      'safety': {
        'enabled': _safetyEnabled,
      },
    };

    // TODO: Save to Firestore
    // await _cameraRepository.saveRules(widget.camera.id, rulesData);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 8),
            Text('تم حفظ القواعد بنجاح'),
          ],
        ),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }
}


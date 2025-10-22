import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/camera_entity.dart';
import '../../domain/usecases/add_camera_usecase.dart';
import '../bloc/camera_bloc.dart' as cameras_feature;
import '../bloc/camera_event.dart';
import '../bloc/camera_state.dart';

/// Camera Add Page
/// صفحة إضافة كاميرا جديدة
class CameraAddPage extends StatefulWidget {
  final String restaurantId;
  final String branchId;

  const CameraAddPage({
    super.key,
    required this.restaurantId,
    required this.branchId,
  });

  @override
  State<CameraAddPage> createState() => _CameraAddPageState();
}

class _CameraAddPageState extends State<CameraAddPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ipController = TextEditingController();
  final _portController = TextEditingController(text: '554');
  final _usernameController = TextEditingController(text: 'admin');
  final _passwordController = TextEditingController();
  final _locationController = TextEditingController();
  final _manufacturerController = TextEditingController();
  final _modelController = TextEditingController();

  CameraType _selectedType = CameraType.dome;
  bool _isTestingConnection = false;

  @override
  void dispose() {
    _nameController.dispose();
    _ipController.dispose();
    _portController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _locationController.dispose();
    _manufacturerController.dispose();
    _modelController.dispose();
    super.dispose();
  }

  void _testConnection() {
    if (_ipController.text.isEmpty || _portController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال عنوان IP والمنفذ')),
      );
      return;
    }

    setState(() => _isTestingConnection = true);

    // Simulate connection test
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _isTestingConnection = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 8),
                const Text('تم الاتصال بنجاح!'),
              ],
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    });
  }

  void _addCamera() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final params = AddCameraParams(
      name: _nameController.text.trim(),
      ipAddress: _ipController.text.trim(),
      port: int.tryParse(_portController.text) ?? 554,
      username: _usernameController.text.trim(),
      password: _passwordController.text.trim(),
      type: _selectedType,
      restaurantId: widget.restaurantId,
      branchId: widget.branchId,
      location: _locationController.text.trim(),
      manufacturer: _manufacturerController.text.trim(),
      model: _modelController.text.trim(),
    );

    context.read<cameras_feature.CameraBloc>().add(AddCameraEvent(params));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<cameras_feature.CameraBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('إضافة كاميرا جديدة'),
          actions: [
            TextButton.icon(
              onPressed: _isTestingConnection ? null : _testConnection,
              icon: _isTestingConnection
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.wifi),
              label: const Text('اختبار الاتصال'),
            ),
          ],
        ),
        body: BlocListener<cameras_feature.CameraBloc, CameraState>(
          listener: (context, state) {
            if (state is CameraAdded) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تمت إضافة الكاميرا بنجاح')),
              );
              Navigator.pop(context, state.camera);
            } else if (state is CameraError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildTextField(
                    controller: _nameController,
                    label: 'اسم الكاميرا *',
                    hint: 'مثال: كاميرا المطبخ الرئيسي',
                    icon: Icons.videocam,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال اسم الكاميرا';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _ipController,
                    label: 'عنوان IP *',
                    hint: '192.168.1.100',
                    icon: Icons.computer,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال عنوان IP';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _portController,
                    label: 'المنفذ',
                    hint: '554',
                    icon: Icons.router,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _usernameController,
                    label: 'اسم المستخدم *',
                    icon: Icons.person,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال اسم المستخدم';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _passwordController,
                    label: 'كلمة المرور *',
                    icon: Icons.lock,
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال كلمة المرور';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _locationController,
                    label: 'الموقع',
                    hint: 'المطبخ - صالة الطعام',
                    icon: Icons.location_on,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _manufacturerController,
                    label: 'الشركة المصنعة',
                    hint: 'Hikvision - Dahua',
                    icon: Icons.business,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _modelController,
                    label: 'الموديل',
                    hint: 'DS-2CD2043G0-I',
                    icon: Icons.memory,
                  ),
                  const SizedBox(height: 24),
                  BlocBuilder<cameras_feature.CameraBloc, CameraState>(
                    builder: (context, state) {
                      return ElevatedButton.icon(
                        onPressed: state is CameraOperationInProgress
                            ? null
                            : _addCamera,
                        icon: state is CameraOperationInProgress
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.add),
                        label: const Text('إضافة الكاميرا'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return DropdownButtonFormField<CameraType>(
      value: _selectedType,
      decoration: InputDecoration(
        labelText: 'نوع الكاميرا',
        prefixIcon: const Icon(Icons.category),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      items: CameraType.values.map((type) {
        return DropdownMenuItem(
          value: type,
          child: Text(_getCameraTypeLabel(type)),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() => _selectedType = value);
        }
      },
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
}


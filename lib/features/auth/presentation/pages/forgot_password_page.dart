import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/core/styles/theme/theme_constants.dart';
import 'package:smart_eye/features/auth/presentation/bloc/auth_bloc.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthPasswordResetEmailSent) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني',
                  style: AppTextStyles.bodyMediumStyle,
                ),
                backgroundColor: AppColors.success,
              ),
            );
            Navigator.pop(context);
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message,
                  style: AppTextStyles.bodyMediumStyle,
                ),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        child: SafeArea(
          child: Column(
            children: [
              // مربع اللوقو في الأعلى - يغطي المساحة كاملة
              Container(
                width: double.infinity,
                color: AppColors.primary,
                padding: const EdgeInsets.fromLTRB(0, 50, 0, 50),
                child: Image.asset(
                  'assets/images/logo/smart_eye_logo.png',
                  width: double.infinity,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 120,
                      alignment: Alignment.center,
                      child: Text(
                        'SMART EYE',
                        style: AppTextStyles.headlineLargeStyle.copyWith(
                          color: AppColors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                ),
              ),
              // النموذج
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(ThemeConstants.mediumSpacing),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: ThemeConstants.mediumSpacing),
                        Text(
                          'أدخل بريدك الإلكتروني وسنرسل لك رابطاً لإعادة تعيين كلمة المرور',
                          style: AppTextStyles.bodyLargeStyle.copyWith(
                            color: AppColors.textSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: ThemeConstants.extraLargeSpacing),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: 'البريد الإلكتروني',
                      filled: true,
                      fillColor: AppColors.surfaceLight,
                      contentPadding: EdgeInsets.all(ThemeConstants.mediumSpacing),
                      border: OutlineInputBorder(
                        borderRadius: ThemeConstants.defaultBorderRadiusValue,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: ThemeConstants.defaultBorderRadiusValue,
                        borderSide: BorderSide(color: AppColors.disabled),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: ThemeConstants.defaultBorderRadiusValue,
                        borderSide: BorderSide(color: AppColors.primary),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال البريد الإلكتروني';
                      }
                      if (!value.contains('@')) {
                        return 'الرجاء إدخال بريد إلكتروني صحيح';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: ThemeConstants.largeSpacing),
                  BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, state) {
                      if (state is AuthLoading) {
                        return CircularProgressIndicator(
                          color: AppColors.primary,
                        );
                      }
                      return ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context.read<AuthBloc>().add(
                                  ForgotPasswordEvent(
                                    email: _emailController.text,
                                  ),
                                );
                          }
                        },
                        style: ButtonStyle(
                          padding: WidgetStateProperty.all(ThemeConstants.buttonPadding),
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: ThemeConstants.defaultBorderRadiusValue,
                            ),
                          ),
                          backgroundColor: WidgetStateProperty.all(AppColors.primary),
                          foregroundColor: WidgetStateProperty.all(AppColors.white),
                        ),
                        child: Text(
                          'إرسال رابط إعادة التعيين',
                          style: AppTextStyles.button,
                        ),
                      );
                    },
                  ),
                ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/core/styles/theme/theme_constants.dart';
import 'package:smart_eye/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:smart_eye/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:smart_eye/features/auth/presentation/pages/register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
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
                      return null;
                    },
                  ),
                  SizedBox(height: ThemeConstants.mediumSpacing),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'كلمة المرور',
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
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال كلمة المرور';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: ThemeConstants.smallSpacing),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ForgotPasswordPage(),
                          ),
                        );
                      },
                      child: Text(
                        'نسيت كلمة المرور؟',
                        style: AppTextStyles.bodyMediumStyle.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: ThemeConstants.largeSpacing),
                  BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, state) {
                      if (state is AuthLoading) {
                        return CircularProgressIndicator(
                          color: AppColors.primary,
                        );
                      }
                      return Column(
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                context.read<AuthBloc>().add(
                                      AuthLoginRequested(
                                        email: _emailController.text,
                                        password: _passwordController.text,
                                      ),
                                    );
                              }
                            },
                            style: ButtonStyle(
                              padding: MaterialStateProperty.all(ThemeConstants.buttonPadding),
                              shape: MaterialStateProperty.all(
                                RoundedRectangleBorder(
                                  borderRadius: ThemeConstants.defaultBorderRadiusValue,
                                ),
                              ),
                              backgroundColor: MaterialStateProperty.all(AppColors.primary),
                              foregroundColor: MaterialStateProperty.all(AppColors.white),
                            ),
                            child: Text(
                              'تسجيل الدخول',
                              style: AppTextStyles.button,
                            ),
                          ),
                          SizedBox(height: ThemeConstants.mediumSpacing),
                          OutlinedButton(
                            onPressed: () {
                              context.read<AuthBloc>().add(TryAppEvent());
                            },
                            style: ButtonStyle(
                              padding: MaterialStateProperty.all(ThemeConstants.buttonPadding),
                              shape: MaterialStateProperty.all(
                                RoundedRectangleBorder(
                                  borderRadius: ThemeConstants.defaultBorderRadiusValue,
                                ),
                              ),
                              side: MaterialStateProperty.all(
                                BorderSide(color: AppColors.primary),
                              ),
                            ),
                            child: Text(
                              'جرب التطبيق',
                              style: AppTextStyles.button.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: ThemeConstants.mediumSpacing),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'ليس لديك حساب؟',
                        style: AppTextStyles.bodyMediumStyle,
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterPage(),
                            ),
                          );
                        },
                        child: Text(
                          'إنشاء حساب',
                          style: AppTextStyles.bodyMediumStyle.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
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

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
} 

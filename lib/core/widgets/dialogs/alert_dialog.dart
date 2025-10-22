import 'package:flutter/material.dart';
import '../../styles/theme/theme_constants.dart';
import '../buttons/primary_button.dart';
import '../buttons/secondary_button.dart';

class AlertDialogWidget extends StatelessWidget {
  final String title;
  final String message;
  final String? confirmText;
  final String? cancelText;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final bool isDestructive;
  final Widget? content;
  final bool showCloseButton;

  const AlertDialogWidget({
    Key? key,
    required this.title,
    required this.message,
    this.confirmText,
    this.cancelText,
    this.onConfirm,
    this.onCancel,
    this.isDestructive = false,
    this.content,
    this.showCloseButton = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: ThemeConstants.defaultBorderRadiusValue,
      ),
      child: Padding(
        padding: ThemeConstants.dialogPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context),
            const SizedBox(height: ThemeConstants.mediumSpacing),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (content != null) ...[
              const SizedBox(height: ThemeConstants.mediumSpacing),
              content!,
            ],
            const SizedBox(height: ThemeConstants.largeSpacing),
            _buildActions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        if (showCloseButton)
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.of(context).pop(),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
      ],
    );
  }

  Widget _buildActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (cancelText != null)
          SecondaryButton(
            text: cancelText!,
            onPressed: onCancel ?? () => Navigator.of(context).pop(false),
          ),
        if (cancelText != null)
          const SizedBox(width: ThemeConstants.mediumSpacing),
        if (confirmText != null)
          PrimaryButton(
            text: confirmText!,
            onPressed: onConfirm ?? () => Navigator.of(context).pop(true),
          ),
      ],
    );
  }

  // طريقة سهلة لعرض مربع حوار تأكيد
  static Future<bool?> showConfirmation(
    BuildContext context, {
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
    bool isDestructive = false,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialogWidget(
        title: title,
        message: message,
        confirmText: confirmText ?? 'تأكيد',
        cancelText: cancelText ?? 'إلغاء',
        isDestructive: isDestructive,
      ),
    );
  }

  // طريقة سهلة لعرض مربع حوار معلومات
  static Future<void> showInfo(
    BuildContext context, {
    required String title,
    required String message,
    String? buttonText,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialogWidget(
        title: title,
        message: message,
        confirmText: buttonText ?? 'حسناً',
      ),
    );
  }

  // طريقة سهلة لعرض مربع حوار خطأ
  static Future<void> showError(
    BuildContext context, {
    String title = 'خطأ',
    required String message,
    String? buttonText,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialogWidget(
        title: title,
        message: message,
        confirmText: buttonText ?? 'حسناً',
        isDestructive: true,
      ),
    );
  }
} 

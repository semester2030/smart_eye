import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:io' show Platform;
import 'screen_sizes.dart';

class AdaptiveWidgets {
  static Widget button({
    required BuildContext context,
    required VoidCallback onPressed,
    required Widget child,
    bool isOutlined = false,
    Color? backgroundColor,
    Color? foregroundColor,
    EdgeInsetsGeometry? padding,
    double? width,
    double? height,
  }) {
    final theme = Theme.of(context);
    final isDesktop = ScreenSizes.isDesktop(context);

    if (isOutlined) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding ?? (isDesktop ? const EdgeInsets.all(16) : const EdgeInsets.all(12)),
          minimumSize: Size(width ?? 0, height ?? (isDesktop ? 48 : 40)),
          foregroundColor: foregroundColor ?? theme.primaryColor,
        ),
        child: child,
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: padding ?? (isDesktop ? const EdgeInsets.all(16) : const EdgeInsets.all(12)),
        minimumSize: Size(width ?? 0, height ?? (isDesktop ? 48 : 40)),
        backgroundColor: backgroundColor ?? theme.primaryColor,
        foregroundColor: foregroundColor ?? theme.colorScheme.onPrimary,
      ),
      child: child,
    );
  }

  static Widget textField({
    required BuildContext context,
    required TextEditingController controller,
    String? labelText,
    String? hintText,
    bool obscureText = false,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    FormFieldValidator<String>? validator,
    bool enabled = true,
    int? maxLines = 1,
    EdgeInsetsGeometry? contentPadding,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    final isDesktop = ScreenSizes.isDesktop(context);
    final defaultPadding = isDesktop
        ? const EdgeInsets.symmetric(horizontal: 16, vertical: 20)
        : const EdgeInsets.symmetric(horizontal: 12, vertical: 16);

    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        contentPadding: contentPadding ?? defaultPadding,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isDesktop ? 8 : 6),
        ),
      ),
      style: TextStyle(fontSize: isDesktop ? 16 : 14),
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onChanged: onChanged,
      validator: validator,
      enabled: enabled,
      maxLines: maxLines,
    );
  }

  static Widget card({
    required BuildContext context,
    required Widget child,
    EdgeInsetsGeometry? padding,
    Color? color,
    double? elevation,
    ShapeBorder? shape,
    bool isClickable = false,
    VoidCallback? onTap,
  }) {
    final isDesktop = ScreenSizes.isDesktop(context);
    final defaultPadding = isDesktop
        ? const EdgeInsets.all(24)
        : const EdgeInsets.all(16);
    final defaultShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(isDesktop ? 12 : 8),
    );

    Widget cardWidget = Card(
      elevation: elevation ?? (isDesktop ? 2 : 1),
      shape: shape ?? defaultShape,
      color: color,
      child: Padding(
        padding: padding ?? defaultPadding,
        child: child,
      ),
    );

    if (isClickable) {
      return InkWell(
        onTap: onTap,
        borderRadius: (shape as RoundedRectangleBorder?)?.borderRadius
            as BorderRadius? ?? BorderRadius.circular(isDesktop ? 12 : 8),
        child: cardWidget,
      );
    }

    return cardWidget;
  }

  static Widget dialog({
    required BuildContext context,
    required Widget child,
    String? title,
    List<Widget>? actions,
    bool scrollable = false,
    EdgeInsetsGeometry? contentPadding,
    EdgeInsetsGeometry? actionsPadding,
  }) {
    final isDesktop = ScreenSizes.isDesktop(context);
    final defaultContentPadding = isDesktop
        ? const EdgeInsets.all(24)
        : const EdgeInsets.all(16);
    final defaultActionsPadding = isDesktop
        ? const EdgeInsets.all(16)
        : const EdgeInsets.all(8);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(isDesktop ? 12 : 8),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: isDesktop ? 600 : double.infinity,
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (title != null)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            if (scrollable)
              Flexible(
                child: SingleChildScrollView(
                  padding: contentPadding ?? defaultContentPadding,
                  child: child,
                ),
              )
            else
              Padding(
                padding: contentPadding ?? defaultContentPadding,
                child: child,
              ),
            if (actions != null)
              Padding(
                padding: actionsPadding ?? defaultActionsPadding,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: actions,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class AdaptiveContainer extends StatelessWidget {
  final Widget child;
  final double? mobileWidth;
  final double? tabletWidth;
  final double? desktopWidth;
  final double? mobileHeight;
  final double? tabletHeight;
  final double? desktopHeight;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final Color? backgroundColor;
  final BoxDecoration? decoration;
  final BorderRadius? borderRadius;

  const AdaptiveContainer({
    Key? key,
    required this.child,
    this.mobileWidth,
    this.tabletWidth,
    this.desktopWidth,
    this.mobileHeight,
    this.tabletHeight,
    this.desktopHeight,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.decoration,
    this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double? width;
    double? height;

    if (ScreenSizes.isDesktop(context)) {
      width = desktopWidth ?? tabletWidth ?? mobileWidth;
      height = desktopHeight ?? tabletHeight ?? mobileHeight;
    } else if (ScreenSizes.isTablet(context)) {
      width = tabletWidth ?? mobileWidth;
      height = tabletHeight ?? mobileHeight;
    } else {
      width = mobileWidth;
      height = mobileHeight;
    }

    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration: decoration ??
          (backgroundColor != null || borderRadius != null
              ? BoxDecoration(
                  color: backgroundColor,
                  borderRadius: borderRadius,
                )
              : null),
      child: child,
    );
  }
}

class AdaptiveText extends StatelessWidget {
  final String text;
  final double? mobileFontSize;
  final double? tabletFontSize;
  final double? desktopFontSize;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const AdaptiveText(
    this.text, {
    Key? key,
    this.mobileFontSize,
    this.tabletFontSize,
    this.desktopFontSize,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double? fontSize;

    if (ScreenSizes.isDesktop(context)) {
      fontSize = desktopFontSize ?? tabletFontSize ?? mobileFontSize;
    } else if (ScreenSizes.isTablet(context)) {
      fontSize = tabletFontSize ?? mobileFontSize;
    } else {
      fontSize = mobileFontSize;
    }

    return Text(
      text,
      style: style?.copyWith(fontSize: fontSize) ??
          TextStyle(fontSize: fontSize),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class AdaptiveButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget child;
  final bool isLoading;
  final bool isOutlined;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final double? borderRadius;

  const AdaptiveButton({
    Key? key,
    required this.onPressed,
    required this.child,
    this.isLoading = false,
    this.isOutlined = false,
    this.backgroundColor,
    this.foregroundColor,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    if (Platform.isIOS) {
      return CupertinoButton(
        onPressed: isLoading ? null : onPressed,
        padding: padding,
        color: isOutlined ? null : (backgroundColor ?? theme.primaryColor),
        child: _buildChild(context),
      );
    }

    return MaterialButton(
      onPressed: isLoading ? null : onPressed,
      color: isOutlined ? null : (backgroundColor ?? theme.primaryColor),
      textColor: foregroundColor,
      padding: padding,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius ?? 8),
        side: isOutlined
            ? BorderSide(color: backgroundColor ?? theme.primaryColor)
            : BorderSide.none,
      ),
      child: _buildChild(context),
    );
  }

  Widget _buildChild(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        width: 24,
        height: 24,
        child: Platform.isIOS
            ? const CupertinoActivityIndicator()
            : const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                strokeWidth: 2,
              ),
      );
    }
    return child;
  }
}

class AdaptiveDialog extends StatelessWidget {
  final String title;
  final String? message;
  final List<AdaptiveDialogAction> actions;
  final Widget? content;
  final bool barrierDismissible;

  const AdaptiveDialog({
    Key? key,
    required this.title,
    this.message,
    required this.actions,
    this.content,
    this.barrierDismissible = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoAlertDialog(
        title: Text(title),
        content: _buildContent(),
        actions: actions.map((action) {
          return CupertinoDialogAction(
            onPressed: action.onPressed,
            isDefaultAction: action.isDefault,
            isDestructiveAction: action.isDestructive,
            child: Text(action.label),
          );
        }).toList(),
      );
    }

    return AlertDialog(
      title: Text(title),
      content: _buildContent(),
      actions: actions.map((action) {
        return TextButton(
          onPressed: action.onPressed,
          style: TextButton.styleFrom(
            foregroundColor: action.isDestructive ? Colors.red : null,
          ),
          child: Text(action.label),
        );
      }).toList(),
    );
  }

  Widget? _buildContent() {
    if (content != null) return content;
    if (message != null) return Text(message!);
    return null;
  }

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    String? message,
    required List<AdaptiveDialogAction> actions,
    Widget? content,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => AdaptiveDialog(
        title: title,
        message: message,
        actions: actions,
        content: content,
        barrierDismissible: barrierDismissible,
      ),
    );
  }
}

class AdaptiveDialogAction {
  final String label;
  final VoidCallback onPressed;
  final bool isDefault;
  final bool isDestructive;

  const AdaptiveDialogAction({
    required this.label,
    required this.onPressed,
    this.isDefault = false,
    this.isDestructive = false,
  });
}

class AdaptiveTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? placeholder;
  final TextInputType? keyboardType;
  final bool obscureText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? Function(String?)? validator;
  final bool autofocus;
  final bool enabled;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final Widget? prefix;
  final Widget? suffix;

  const AdaptiveTextField({
    Key? key,
    this.controller,
    this.placeholder,
    this.keyboardType,
    this.obscureText = false,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.autofocus = false,
    this.enabled = true,
    this.textInputAction,
    this.focusNode,
    this.prefix,
    this.suffix,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoTextField(
        controller: controller,
        placeholder: placeholder,
        keyboardType: keyboardType,
        obscureText: obscureText,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        autofocus: autofocus,
        enabled: enabled,
        textInputAction: textInputAction,
        focusNode: focusNode,
        prefix: prefix,
        suffix: suffix,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      );
    }

    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: placeholder,
        prefixIcon: prefix,
        suffixIcon: suffix,
        border: const OutlineInputBorder(),
      ),
      keyboardType: keyboardType,
      obscureText: obscureText,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      validator: validator,
      autofocus: autofocus,
      enabled: enabled,
      textInputAction: textInputAction,
      focusNode: focusNode,
    );
  }
}

class AdaptiveScaffold extends StatelessWidget {
  final Widget? title;
  final List<Widget>? actions;
  final Widget body;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final bool resizeToAvoidBottomInset;

  const AdaptiveScaffold({
    Key? key,
    this.title,
    this.actions,
    required this.body,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.drawer,
    this.resizeToAvoidBottomInset = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: title == null
            ? null
            : CupertinoNavigationBar(
                middle: title,
                trailing: actions == null
                    ? null
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: actions!,
                      ),
              ),
        child: SafeArea(
          bottom: bottomNavigationBar != null,
          child: Column(
            children: [
              Expanded(child: body),
              if (bottomNavigationBar != null) bottomNavigationBar!,
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: title == null
          ? null
          : AppBar(
              title: title,
              actions: actions,
            ),
      body: body,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
      drawer: drawer,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
    );
  }
}

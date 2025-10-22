import 'package:flutter/material.dart';

/// Widget مركزي لعرض شعار SMART EYE
/// يمكن استخدامه في جميع الشاشات بمرونة في الحجم
class SmartEyeLogo extends StatelessWidget {
  /// ارتفاع الشعار (إذا لم يتم تحديده، سيستخدم العرض)
  final double? height;
  
  /// عرض الشعار (الافتراضي: 200)
  final double? width;
  
  /// هل يتم عرض الشعار بحجم صغير (للشاشات الداخلية)
  final bool isSmall;
  
  /// هل يتم عرض الشعار بشكل مركزي
  final bool centered;

  const SmartEyeLogo({
    Key? key,
    this.height,
    this.width,
    this.isSmall = false,
    this.centered = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // حساب الحجم بناءً على isSmall
    final double effectiveWidth = width ?? (isSmall ? 120 : 200);
    final double effectiveHeight = height ?? (isSmall ? 40 : 60);

    final Widget logo = Image.asset(
      'assets/images/logo/smart_eye_logo.png',
      width: effectiveWidth,
      height: effectiveHeight,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        // في حالة عدم وجود الصورة، نعرض نص بديل
        return Container(
          width: effectiveWidth,
          height: effectiveHeight,
          alignment: Alignment.center,
          child: Text(
            'SMART EYE',
            style: TextStyle(
              fontSize: isSmall ? 18 : 24,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
        );
      },
    );

    if (centered) {
      return Center(child: logo);
    }
    
    return logo;
  }
}

/// Widget للوقو في شاشات تسجيل الدخول (حجم كبير يغطي المساحة الكاملة)
class SmartEyeLogoLarge extends StatelessWidget {
  const SmartEyeLogoLarge({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // استخدام MediaQuery للحصول على عرض الشاشة
    final screenWidth = MediaQuery.of(context).size.width;
    return SmartEyeLogo(
      width: screenWidth * 0.9, // 90% من عرض الشاشة
      height: 150, // ارتفاع كبير
      centered: true,
    );
  }
}

/// Widget للوقو في AppBar (حجم صغير)
class SmartEyeLogoAppBar extends StatelessWidget {
  const SmartEyeLogoAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SmartEyeLogo(
      isSmall: true,
    );
  }
}


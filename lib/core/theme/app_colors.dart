import 'package:flutter/material.dart';

abstract class AppColors {
  Brightness get brightness;

  // ألوان الـ ColorScheme الأساسية
  Color get primaryColor;
  Color get onPrimaryColor;
  Color get secondaryColor;
  Color get onSecondaryColor;
  Color get surfaceColor;
  Color get onSurfaceColor;
  Color get errorColor;
  Color get onErrorColor;

  // ألوان إضافية خاصة بتصميم LungGuard (للخلفيات، الحدود، والحالات الطبية)
  Color get scaffoldBackground;
  Color get primaryLight;
  Color get primaryDark;
  Color get primaryAccent;
  Color get primarySoftBg;
  Color get primaryContainer;
  Color get surfaceVariant;

  Color get textSecondary;
  Color get textMuted;
  Color get textPlaceholder;

  Color get borderDefault;
  Color get borderSubtle;
  Color get borderDashed;

  Color get successColor;
  Color get successBg;
  Color get warningColor;
  Color get warningBg;
  Color get errorBg;
}

class LightAppColors implements AppColors {
  const LightAppColors();

  @override
  Brightness get brightness => Brightness.light;

  // ColorScheme Colors
  @override
  Color get primaryColor => const Color(0xFF5B23A3); // البنفسجي الأساسي
  @override
  Color get onPrimaryColor => const Color(0xFFFFFFFF); // الأبيض فوق الأزرار
  @override
  Color get secondaryColor => const Color(0xFF8A52D1); // البنفسجي الثانوي
  @override
  Color get onSecondaryColor => const Color(0xFFFFFFFF);
  @override
  Color get surfaceColor => const Color(0xFFFFFFFF); // خلفية الكروت والـ AppBar
  @override
  Color get onSurfaceColor => const Color(0xFF221A2E); // لون العناوين والنصوص الأساسية
  @override
  Color get errorColor => const Color(0xFFC43D3D); // الأحمر للتنبيهات وتسجيل الخروج
  @override
  Color get onErrorColor => const Color(0xFFFFFFFF);

  // LungGuard Extra Colors
  @override
  Color get scaffoldBackground => const Color(0xFFF8F6FB); // خلفية الشاشات
  @override
  Color get primaryLight => const Color(0xFF6F33BD); // أزرار الـ Switch النشطة
  @override
  Color get primaryDark => const Color(0xFF3D1470); // بنفسجي داكن للشعار
  @override
  Color get primaryAccent => const Color(0xFF8A52D1); // حدود الحقول النشطة
  @override
  Color get primarySoftBg => const Color(0xFFF5F0FC); // خلفية الشارات الفاتحة
  @override
  Color get primaryContainer => const Color(0xFFE9DEF8);
  @override
  Color get surfaceVariant => const Color(0xFFEFEAF5); // خلفية التبويبات (Tabs)

  @override
  Color get textSecondary => const Color(0xFF3E3448); // نصوص الفقرات
  @override
  Color get textMuted => const Color(0xFF6C6378); // النصوص الفرعية والوصف
  @override
  Color get textPlaceholder => const Color(0xFF9A90A8); // نصوص الـ Hint والأيقونات غير النشطة

  @override
  Color get borderDefault => const Color(0xFFEBE6F1); // حدود الكروت وحقول الإدخال
  @override
  Color get borderSubtle => const Color(0xFFECE7F2); // الفواصل الخفيفة
  @override
  Color get borderDashed => const Color(0xFFC4A9EC); // حدود مربع رفع الأشعة

  @override
  Color get successColor => const Color(0xFF1D8F5F); // أخضر الحالة الآمنة
  @override
  Color get successBg => const Color(0xFFE3F4EC);
  @override
  Color get warningColor => const Color(0xFFB86E0A); // برتقالي التنبيه والمتابعة
  @override
  Color get warningBg => const Color(0xFFFDF0DC);
  @override
  Color get errorBg => const Color(0xFFFBE7E7);
}

class DarkAppColors implements AppColors {
  const DarkAppColors();

  @override
  Brightness get brightness => Brightness.dark;

  // ColorScheme Colors (مقترحة متناسقة مع هوية LungGuard للوضع الليلي)
  @override
  Color get primaryColor => const Color(0xFFA77CE0);
  @override
  Color get onPrimaryColor => const Color(0xFF1C1230);
  @override
  Color get secondaryColor => const Color(0xFFC49CFF);
  @override
  Color get onSecondaryColor => const Color(0xFF1C1230);
  @override
  Color get surfaceColor => const Color(0xFF1F1530);
  @override
  Color get onSurfaceColor => const Color(0xFFF8F6FB);
  @override
  Color get errorColor => const Color(0xFFE2584D);
  @override
  Color get onErrorColor => const Color(0xFFFFFFFF);

  // LungGuard Extra Colors
  @override
  Color get scaffoldBackground => const Color(0xFF140D21);
  @override
  Color get primaryLight => const Color(0xFF8A52D1);
  @override
  Color get primaryDark => const Color(0xFFDCC8F5);
  @override
  Color get primaryAccent => const Color(0xFFC49CFF);
  @override
  Color get primarySoftBg => const Color(0xFF2B1E42);
  @override
  Color get primaryContainer => const Color(0xFF3A2A52);
  @override
  Color get surfaceVariant => const Color(0xFF281C3D);

  @override
  Color get textSecondary => const Color(0xFFD8C6F2);
  @override
  Color get textMuted => const Color(0xFFB49AD6);
  @override
  Color get textPlaceholder => const Color(0xFF7D6B99);

  @override
  Color get borderDefault => const Color(0xFF35264D);
  @override
  Color get borderSubtle => const Color(0xFF291D3D);
  @override
  Color get borderDashed => const Color(0xFF6F33BD);

  @override
  Color get successColor => const Color(0xFF5CC196);
  @override
  Color get successBg => const Color(0xFF163329);
  @override
  Color get warningColor => const Color(0xFFE9B44C);
  @override
  Color get warningBg => const Color(0xFF382914);
  @override
  Color get errorBg => const Color(0xFF3B1818);
}
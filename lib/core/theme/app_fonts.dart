import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// خطوط LungGuard: Fraunces + Plus Jakarta للإنجليزي، Cairo للعربي
class AppFonts {
  static bool isArabic(BuildContext context) =>
      Localizations.localeOf(context).languageCode == 'ar';

  // العناوين الكبيرة (اسم التطبيق، Hello!)
  static TextStyle display(
      BuildContext context, {
        required double size,
        required Color color,
        FontWeight weight = FontWeight.w700,
        double? height,
      }) {
    return isArabic(context)
        ? GoogleFonts.cairo(
        fontSize: size, fontWeight: weight, color: color, height: height)
        : GoogleFonts.fraunces(
        fontSize: size, fontWeight: weight, color: color, height: height);
  }

  // النصوص العادية
  static TextStyle body(
      BuildContext context, {
        required double size,
        required Color color,
        FontWeight weight = FontWeight.w400,
        double? height,
      }) {
    return isArabic(context)
        ? GoogleFonts.cairo(
        fontSize: size, fontWeight: weight, color: color, height: height)
        : GoogleFonts.plusJakartaSans(
        fontSize: size, fontWeight: weight, color: color, height: height);
  }
}
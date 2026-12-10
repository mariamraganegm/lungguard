import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/resources/app_assets.dart';
import '../widgets/language_button.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Instantly remove native splash as soon as main detailed Flutter splash widget is mounted
    FlutterNativeSplash.remove();

    _timer = Timer(const Duration(milliseconds: 1800), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.4, 1.0],
            colors: [
              Color(0xFFF3EBFA),
              Color(0xFFFBF8FD),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 2),

              // Glowing Circle Container with Lungs SVG Icon
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF5B23A3).withValues(alpha: 0.12),
                      blurRadius: 40,
                      spreadRadius: 12,
                      offset: const Offset(0, 8),
                    ),
                    BoxShadow(
                      color: const Color(0xFF5B23A3).withValues(alpha: 0.05),
                      blurRadius: 15,
                      spreadRadius: 2,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppAssets.lungs,
                    width: 65,
                    height: 65,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // App Name "LungGuard"
              Text(
                'appName'.tr(),
                style: isArabic
                    ? GoogleFonts.cairo(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF381467),
                      )
                    : GoogleFonts.fraunces(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF381467),
                      ),
              ),

              const SizedBox(height: 8),

              // Centered Purple Divider Line
              Container(
                width: 100,
                height: 3.5,
                decoration: BoxDecoration(
                  color: const Color(0xFF5B23A3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              const SizedBox(height: 12),

              // Subtitle
              Text(
                'splashSubtitle'.tr(),
                style: isArabic
                    ? GoogleFonts.cairo(
                        fontSize: 15,
                        color: const Color(0xFF7B6F88),
                        fontWeight: FontWeight.w500,
                      )
                    : GoogleFonts.plusJakartaSans(
                        fontSize: 15,
                        color: const Color(0xFF7B6F88),
                        fontWeight: FontWeight.w500,
                      ),
                textAlign: TextAlign.center,
              ),

              const Spacer(flex: 3),

              // Page Indicator Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(isActive: false),
                  const SizedBox(width: 8),
                  _buildDot(isActive: true),
                  const SizedBox(width: 8),
                  _buildDot(isActive: false),
                ],
              ),

              const SizedBox(height: 18),

              // Version Footer
              Text(
                'splashVersion'.tr(),
                style: isArabic
                    ? GoogleFonts.cairo(
                        fontSize: 12,
                        color: const Color(0xFF988C9F),
                      )
                    : GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        color: const Color(0xFF988C9F),
                      ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot({required bool isActive}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isActive ? 9 : 8,
      height: isActive ? 9 : 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? const Color(0xFF5B23A3) : const Color(0xFFD6C6EC),
      ),
    );
  }
}

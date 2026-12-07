import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../widgets/language_button.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  static const String routName = "onboarding_screen";
  final AppColors appColors;
  const OnboardingScreen({super.key, required this.appColors});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topCenter,
            radius: 0.9,
            colors: [
              Color(0xFFE4D6F6),
              Color(0xFFF8F4FD),
              Colors.white,
            ],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // زر "تخطي" في الأعلى
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, LoginScreen.routName);
                    },
                    child: Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: widget.appColors.textMuted,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                // عرض صورة المستطيل الثابتة
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    "assets/images/lung_card.png",
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 16),

                // العنوان الرئيسي
                Text(
                  'AI-powered early\ndetection of lung cancer',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.fraunces(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: widget.appColors.primaryDark,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 8),

                // الوصف التوضيحي
                Text(
                  'Upload your chest CT scan and our AI model reviews it for early signs of abnormalities, then gives you a clear report.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: widget.appColors.textMuted,
                    height: 1.3,
                  ),
                ),

                const Spacer(),

                // مؤشر النقاط (Dots)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildDot(isActive: true),
                    _buildDot(isActive: false),
                    _buildDot(isActive: false),
                  ],
                ),

                const SizedBox(height: 16),

                // زر "Get started" في الأسفل
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, LoginScreen.routName);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5B23A3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Get started',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // النص الأمني أسفل الصفحة
                Text(
                  '🔒 Your data is encrypted and private.',
                  style: TextStyle(
                    fontSize: 11,
                    color: widget.appColors.textMuted,
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // دالة النقاط
  Widget _buildDot({required bool isActive}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 20 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF5B23A3) : const Color(0xFF5B23A3).withOpacity(0.3),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
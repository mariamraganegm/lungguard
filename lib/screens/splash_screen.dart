import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/provider/app_config_provider.dart';
import '../core/theme/app_colors.dart';
import '../widgets/language_button.dart';
import 'package:lungGuard/screens/on_boarding.dart';

class SplashScreen extends StatefulWidget {
  static const String routName="splash_screen";
  final AppColors appColors;
  const SplashScreen({super.key, required this.appColors});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    Future.delayed(Duration(seconds:5),(){
      Navigator.pushReplacementNamed(context,OnboardingScreen .routName);
    });
  }
  @override
  Widget build(BuildContext context) {
    var porvider=Provider.of<AppConfigProvider>(context);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topCenter,
            radius: 0.9,
            colors: [
              const Color(0xFFE4D6F6), // splashGradientTop
              const Color(0xFFF8F4FD), // splashGradientMid
              widget.appColors.surfaceColor,  // #FFFFFF
            ],
            stops: const [0.0, 0.55, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 3),
              Image.asset(
                "assets/images/logo.png",
                width: 200,
                height: 200,
              ),
              Text(
                'LungGuard',
                style: GoogleFonts.fraunces(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: widget.appColors.primaryDark,
                ),
              ),
              FractionallySizedBox(
                widthFactor: 0.2, // سيأخذ 20% فقط من عرض الشاشة
                child: Divider(
                  thickness: 3,
                  color: widget.appColors.secondaryColor,
                  radius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Early detection. Better outcomes.',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: widget.appColors.textMuted,
                ),
              ),
              const Spacer(flex: 3),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFF5B23A3),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: const Color(0xFF5B23A3).withOpacity(0.4),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: const Color(0xFF5B23A3).withOpacity(0.4),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Text(
                'AI-assisted lung screening • v2.0',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: widget.appColors.textMuted,
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
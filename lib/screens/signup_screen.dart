import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/provider/app_config_provider.dart';
import '../core/provider/auth_textField.dart';
import '../core/theme/app_colors.dart';
import '../widgets/language_button.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  static const String routName = "signup_screen";
  final AppColors appColors;
  const SignupScreen({super.key, required this.appColors});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.appColors;
    final provider = Provider.of<AppConfigProvider>(context);
    final bool isAr = provider.appLanguage == 'ar';

    // دالة صغيرة تختار النص حسب اللغة
    String tr(String en, String ar) => isAr ? ar : en;

    final Image hero = Image.asset(
      "assets/images/lungguard_shield_lungs_graphic.png",
      height: 160,
      fit: BoxFit.contain,
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [c.primarySoftBg, c.surfaceColor],
            stops: const [0.0, 0.45],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // مسافة لشريط اللغة (لأن الجسم خلف الـ AppBar)
                const SizedBox(height: kToolbarHeight + 4),

                // الشعار الصغير + الاسم
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/lungguard_shield_lungs_graphic.png",
                        width: 28, height: 28),
                    const SizedBox(width: 12),
                    Text(
                      tr('LungGuard', 'لَنْج جارد'),
                      style: isAr
                          ? GoogleFonts.cairo(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: c.primaryDark)
                          : GoogleFonts.fraunces(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: c.primaryDark),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // الصورة الرئيسية (تنعكس في العربي)
                Center(
                  child: isAr
                      ? Transform.flip(flipX: true, child: hero)
                      : hero,
                ),

                const SizedBox(height: 8),

                // العنوان
                Text(
                  tr('Hello!', 'مرحباً!'),
                  textAlign: TextAlign.center,
                  style: isAr
                      ? GoogleFonts.cairo(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: c.primaryDark)
                      : GoogleFonts.fraunces(
                      fontSize: 38,
                      fontWeight: FontWeight.w700,
                      color: c.primaryDark),
                ),

                const SizedBox(height: 8),

                // الوصف
                Text(
                  isAr
                      ? 'لنبدأ. أنشئ حسابك لتعتني بصحة رئتيك ♡'
                      : "Let's get started. Create your account to\ntake care of your lung health ♡",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 15, color: c.textMuted, height: 1.5),
                ),

                const SizedBox(height: 20),

                // الحقول
                AuthTextField(
                  appColors: c,
                  icon: Icons.person_outline_rounded,
                  hint: tr('Full name', 'الاسم الكامل'),
                  controller: _nameController,
                ),
                const SizedBox(height: 14),
                AuthTextField(
                  appColors: c,
                  icon: Icons.mail_outline_rounded,
                  hint: tr('Email address', 'البريد الإلكتروني'),
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 14),
                AuthTextField(
                  appColors: c,
                  icon: Icons.lock_outline_rounded,
                  hint: tr('Create password', 'أنشئ كلمة المرور'),
                  isPassword: true,
                  controller: _passwordController,
                ),
                const SizedBox(height: 14),
                AuthTextField(
                  appColors: c,
                  icon: Icons.lock_outline_rounded,
                  hint: tr('Confirm password', 'أكّد كلمة المرور'),
                  isPassword: true,
                  controller: _confirmController,
                ),

                const SizedBox(height: 20),

                // زر إنشاء الحساب
                SizedBox(
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: c.primaryColor,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: Text(
                      tr('Sign up', 'إنشاء حساب'),
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: c.onPrimaryColor,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // لديك حساب بالفعل؟
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      tr('Already have an account? ', 'لديك حساب بالفعل؟ '),
                      style: TextStyle(fontSize: 14, color: c.textMuted),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushReplacementNamed(
                          context, LoginScreen.routName),
                      child: Text(
                        tr('Sign in', 'تسجيل الدخول'),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: c.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // النص الأمني
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.verified_user_outlined,
                        size: 18, color: c.textMuted),
                    const SizedBox(width: 8),
                    Text(
                      tr('Protected with end-to-end encryption',
                          'محمي بتشفير كامل بين الطرفين'),
                      style: TextStyle(fontSize: 13, color: c.textMuted),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
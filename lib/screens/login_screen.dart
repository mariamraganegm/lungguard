import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lungGuard/screens/signup_screen.dart';
import 'package:provider/provider.dart';
import '../core/provider/app_config_provider.dart';
import '../core/provider/auth_textField.dart';
import '../core/theme/app_colors.dart';
import '../widgets/language_button.dart';


class LoginScreen extends StatefulWidget {
  static const String routName = "login_screen";
  final AppColors appColors;
  const LoginScreen({super.key, required this.appColors});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.appColors;
    final provider = Provider.of<AppConfigProvider>(context);
    final bool isAr = provider.appLanguage == 'ar';

    // دالة صغيرة تختار النص حسب اللغة
    String tr(String en, String ar) => isAr ? ar : en;

    return Scaffold(
      backgroundColor: c.surfaceColor,
      appBar: const CustomAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // الشعار
              Center(
                child: Container(
                  width: 74,
                  height: 74,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: c.primarySoftBg,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Image.asset("assets/images/logo.png"),
                ),
              ),

              const SizedBox(height: 10),

              // اسم التطبيق
              Text(
                tr('LungGuard', 'لَنْج جارد'),
                textAlign: TextAlign.center,
                style: isAr
                    ? GoogleFonts.cairo(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: c.primaryDark)
                    : GoogleFonts.fraunces(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: c.primaryDark),
              ),

              const SizedBox(height: 26),

              // العنوان الرئيسي
              Text(
                tr('Welcome back', 'أهلاً بعودتك'),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  color: c.onSurfaceColor,
                ),
              ),

              const SizedBox(height: 10),

              // الوصف
              Text(
                tr('Sign in to see your scans and reports',
                    'سجّل الدخول لعرض فحوصاتك وتقاريرك'),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: c.textMuted),
              ),

              const SizedBox(height: 26),

              // حقل البريد
              AuthTextField(
                appColors: c,
                icon: Icons.mail_outline_rounded,
                label: tr('Email', 'البريد الإلكتروني'),
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 14),

              // حقل كلمة المرور
              AuthTextField(
                appColors: c,
                icon: Icons.lock_outline_rounded,
                label: tr('Password', 'كلمة المرور'),
                isPassword: true,
                controller: _passwordController,
              ),

              // نسيت كلمة المرور
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    tr('Forgot password?', 'نسيت كلمة المرور؟'),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: c.primaryColor,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // زر تسجيل الدخول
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
                    tr('Sign in', 'تسجيل الدخول'),
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: c.onPrimaryColor,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // رابط إنشاء حساب
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    tr('New to LungGuard? ', 'جديد على لَنْج جارد؟ '),
                    style: TextStyle(fontSize: 14, color: c.textMuted),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(
                        context, SignupScreen.routName),
                    child: Text(
                      tr('Create account', 'أنشئ حساباً'),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: c.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 60),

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
    );
  }
}
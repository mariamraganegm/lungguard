import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/resources/app_assets.dart';
import '../core/resources/validator.dart';
import '../widgets/language_button.dart';
import 'home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isPasswordObscured = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),

                // Top Header Logo
                Center(
                  child: Container(
                    width: 68,
                    height: 68,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFF3EBFA),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.lungs,
                        width: 36,
                        height: 36,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // App Name
                Text(
                  'appName'.tr(),
                  style: isArabic
                      ? GoogleFonts.cairo(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF381467),
                        )
                      : GoogleFonts.fraunces(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF381467),
                        ),
                ),

                const SizedBox(height: 24),

                // Headline "Welcome back"
                Text(
                  'welcomeBack'.tr(),
                  style: isArabic
                      ? GoogleFonts.cairo(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF381467),
                        )
                      : GoogleFonts.fraunces(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF381467),
                        ),
                ),

                const SizedBox(height: 6),

                // Subtitle
                Text(
                  'loginSubtitle'.tr(),
                  style: isArabic
                      ? GoogleFonts.cairo(
                          fontSize: 13.5,
                          color: const Color(0xFF756A83),
                        )
                      : GoogleFonts.plusJakartaSans(
                          fontSize: 13.5,
                          color: const Color(0xFF756A83),
                        ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 32),

                // Email Field (email.svg)
                TextFormField(
                  controller: _emailController,
                  validator: AppValidator.emailValidator,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  style: isArabic
                      ? GoogleFonts.cairo(fontSize: 14)
                      : GoogleFonts.plusJakartaSans(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: 'email'.tr(),
                    labelStyle: const TextStyle(color: Color(0xFF8E8299)),
                    hintText: 'ahmed.alharbi@email.com',
                    hintStyle: const TextStyle(color: Color(0xFFB8AEC5), fontSize: 13),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: SvgPicture.asset(
                        AppAssets.email,
                        width: 18,
                        height: 18,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFE2D9F3)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFE2D9F3)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                          color: Color(0xFF5B23A3), width: 1.5),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Password Field (password.svg)
                TextFormField(
                  controller: _passwordController,
                  obscureText: _isPasswordObscured,
                  validator: AppValidator.passwordValidator,
                  textInputAction: TextInputAction.done,
                  style: isArabic
                      ? GoogleFonts.cairo(fontSize: 14)
                      : GoogleFonts.plusJakartaSans(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: 'password'.tr(),
                    labelStyle: const TextStyle(color: Color(0xFF8E8299)),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: SvgPicture.asset(
                        AppAssets.password,
                        width: 18,
                        height: 18,
                      ),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordObscured
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: const Color(0xFF8E8299),
                        size: 20,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordObscured = !_isPasswordObscured;
                        });
                      },
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFE2D9F3)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFE2D9F3)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                          color: Color(0xFF5B23A3), width: 1.5),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Forgot Password Link
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 0),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'forgotPassword'.tr(),
                      style: isArabic
                          ? GoogleFonts.cairo(
                              fontSize: 12.5,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF5B23A3),
                            )
                          : GoogleFonts.plusJakartaSans(
                              fontSize: 12.5,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF5B23A3),
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Sign In Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _submitLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5B23A3),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      'signIn'.tr(),
                      style: isArabic
                          ? GoogleFonts.cairo(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            )
                          : GoogleFonts.plusJakartaSans(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Footer Navigation Row ("New to LungGuard? Create account")
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'newToApp'.tr(),
                      style: isArabic
                          ? GoogleFonts.cairo(
                              fontSize: 13.5,
                              color: const Color(0xFF756A83),
                            )
                          : GoogleFonts.plusJakartaSans(
                              fontSize: 13.5,
                              color: const Color(0xFF756A83),
                            ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const SignupScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'createAccount'.tr(),
                        style: isArabic
                            ? GoogleFonts.cairo(
                                fontSize: 13.5,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF5B23A3),
                              )
                            : GoogleFonts.plusJakartaSans(
                                fontSize: 13.5,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF5B23A3),
                              ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 36),

                // Security Encryption Notice
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.shield_outlined,
                      size: 14,
                      color: Color(0xFF8E8299),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'encrypted'.tr(),
                      style: isArabic
                          ? GoogleFonts.cairo(
                              fontSize: 11.5,
                              color: const Color(0xFF8E8299),
                            )
                          : GoogleFonts.plusJakartaSans(
                              fontSize: 11.5,
                              color: const Color(0xFF8E8299),
                            ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/resources/app_assets.dart';
import '../core/resources/validator.dart';
import '../widgets/language_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submitSignup() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account Created Successfully!')),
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
                // Top Header Logo & Icon
                Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 70,
                        height: 70,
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
                      Positioned(
                        right: 4,
                        bottom: 4,
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            color: Color(0xFF5B23A3),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                      ),
                    ],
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

                const SizedBox(height: 20),

                // Headline "Hello!"
                Text(
                  'hello'.tr(),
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
                  'signupSubtitle'.tr(),
                  style: isArabic
                      ? GoogleFonts.cairo(
                          fontSize: 13,
                          color: const Color(0xFF756A83),
                        )
                      : GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: const Color(0xFF756A83),
                        ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 28),

                // Full Name Field (profile.svg)
                TextFormField(
                  controller: _nameController,
                  validator: AppValidator.nameValidator,
                  textInputAction: TextInputAction.next,
                  style: isArabic
                      ? GoogleFonts.cairo(fontSize: 14)
                      : GoogleFonts.plusJakartaSans(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: 'fullName'.tr(),
                    labelStyle: const TextStyle(color: Color(0xFF8E8299)),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: SvgPicture.asset(
                        AppAssets.profile,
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
                    labelText: 'emailAddress'.tr(),
                    labelStyle: const TextStyle(color: Color(0xFF8E8299)),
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

                // Create Password Field (password.svg)
                TextFormField(
                  controller: _passwordController,
                  obscureText: _isPasswordObscured,
                  validator: AppValidator.passwordValidator,
                  textInputAction: TextInputAction.next,
                  style: isArabic
                      ? GoogleFonts.cairo(fontSize: 14)
                      : GoogleFonts.plusJakartaSans(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: 'createPassword'.tr(),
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

                const SizedBox(height: 16),

                // Confirm Password Field (password.svg)
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: _isConfirmPasswordObscured,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return isArabic
                          ? 'يرجى تأكيد كلمة المرور'
                          : 'Please confirm your password';
                    }
                    if (value != _passwordController.text) {
                      return isArabic
                          ? 'كلمتا المرور غير متطابقتين'
                          : 'Passwords do not match';
                    }
                    return null;
                  },
                  textInputAction: TextInputAction.done,
                  style: isArabic
                      ? GoogleFonts.cairo(fontSize: 14)
                      : GoogleFonts.plusJakartaSans(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: 'confirmPassword'.tr(),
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
                        _isConfirmPasswordObscured
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: const Color(0xFF8E8299),
                        size: 20,
                      ),
                      onPressed: () {
                        setState(() {
                          _isConfirmPasswordObscured =
                              !_isConfirmPasswordObscured;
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

                const SizedBox(height: 28),

                // Sign Up Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _submitSignup,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5B23A3),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      'signUp'.tr(),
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

                // Footer Navigation Row ("Already have an account? Sign in")
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'haveAccount'.tr(),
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
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        'signIn'.tr(),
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

                const SizedBox(height: 28),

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

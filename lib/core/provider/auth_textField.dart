import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// حقل إدخال لشاشتي الدخول والتسجيل
class AuthTextField extends StatefulWidget {
  final AppColors appColors;
  final IconData icon;
  final String? label; // عنوان صغير فوق القيمة (شاشة الدخول)
  final String? hint; // نص إرشادي (شاشة التسجيل)
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType? keyboardType;

  const AuthTextField({
    super.key,
    required this.appColors,
    required this.icon,
    this.label,
    this.hint,
    this.isPassword = false,
    this.controller,
    this.keyboardType,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  final FocusNode _focus = FocusNode();
  bool _hidden = true;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.appColors;
    final focused = _focus.hasFocus;

    return Container(
      decoration: BoxDecoration(
        color: c.surfaceColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: focused ? c.primaryAccent : c.borderDefault,
          width: focused ? 1.4 : 1,
        ),
      ),
      child: TextField(
        controller: widget.controller,
        focusNode: _focus,
        keyboardType: widget.keyboardType,
        obscureText: widget.isPassword && _hidden,
        style: TextStyle(fontSize: 15, color: c.onSurfaceColor),
        decoration: InputDecoration(
          labelText: widget.label,
          hintText: widget.hint,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          labelStyle: TextStyle(fontSize: 12, color: c.textMuted),
          hintStyle: TextStyle(fontSize: 15, color: c.textPlaceholder),
          border: InputBorder.none,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 4, vertical: 18),
          prefixIcon: Icon(widget.icon, color: c.primaryColor),
          suffixIcon: widget.isPassword
              ? IconButton(
            onPressed: () => setState(() => _hidden = !_hidden),
            icon: Icon(
              _hidden
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: c.primaryColor,
            ),
          )
              : null,
        ),
      ),
    );
  }
}
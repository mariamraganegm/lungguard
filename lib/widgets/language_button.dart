import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/provider/app_config_provider.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 10);
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    bool isArabic = provider.appLanguage == 'ar';

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8), // خلفية خفيفة للزر عشان يبان بوضوح
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: const Color(0xFF5B23A3), width: 1.5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.0),
                  child: Icon(
                    Icons.language,
                    color: Color(0xFF5B23A3),
                    size: 18,
                  ),
                ),

                // زر English
                GestureDetector(
                  onTap: () {
                    provider.changeLanguage('en');
                    setState(() {});
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: !isArabic ? const Color(0xFF5B23A3) : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'EN',
                      style: TextStyle(
                        color: !isArabic ? Colors.white : const Color(0xFF5B23A3),
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 4),

                // زر العربية
                GestureDetector(
                  onTap: () {
                    provider.changeLanguage('ar');
                    setState(() {});
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: isArabic ? const Color(0xFF5B23A3) : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'ع',
                      style: TextStyle(
                        color: isArabic ? Colors.white : const Color(0xFF5B23A3),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
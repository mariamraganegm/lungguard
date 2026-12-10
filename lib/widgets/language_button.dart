import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/provider/app_config_provider.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showSkip;
  final VoidCallback? onSkipPressed;
  final Widget? leading;
  final List<Widget>? extraActions;

  const CustomAppBar({
    super.key,
    this.showSkip = false,
    this.onSkipPressed,
    this.leading,
    this.extraActions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 8);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: showSkip
          ? Align(
              alignment: AlignmentDirectional.centerStart,
              child: GestureDetector(
                onTap: onSkipPressed,
                child: Text(
                  'skip'.tr(),
                  style: context.locale.languageCode == 'ar'
                      ? GoogleFonts.cairo(
                          fontSize: 15,
                          color: const Color(0xFF6C6378),
                          fontWeight: FontWeight.w600,
                        )
                      : GoogleFonts.plusJakartaSans(
                          fontSize: 15,
                          color: const Color(0xFF6C6378),
                          fontWeight: FontWeight.w600,
                        ),
                ),
              ),
            )
          : leading,
      actions: [
        ...?extraActions,
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
          child: CustomAppBarSwitcher(),
        ),
      ],
    );
  }
}

class CustomAppBarSwitcher extends StatelessWidget {
  const CustomAppBarSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppConfigProvider>(context);
    final bool isArabic = context.locale.languageCode == 'ar';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white,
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
              size: 16,
            ),
          ),
          GestureDetector(
            onTap: () {
              provider.changeLanguage(context, 'en');
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: !isArabic ? const Color(0xFF5B23A3) : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'EN',
                style: TextStyle(
                  color: !isArabic ? Colors.white : const Color(0xFF5B23A3),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 2),
          GestureDetector(
            onTap: () {
              provider.changeLanguage(context, 'ar');
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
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
    );
  }
}

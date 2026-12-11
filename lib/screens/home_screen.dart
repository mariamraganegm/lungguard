import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/models/scan_model.dart';
import '../core/resources/app_assets.dart';
import '../widgets/language_button.dart';
import 'symptoms_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  late List<ScanModel> _scans;

  @override
  void initState() {
    super.initState();
    _initSampleData();
  }

  void _initSampleData() {
    _scans = [
      ScanModel(
        id: '1',
        title: 'lungScan'.tr(),
        date: '18 مايو 2026',
        status: 'lowRisk'.tr(),
        isLowRisk: true,
      ),
      ScanModel(
        id: '2',
        title: 'lungScan'.tr(),
        date: '12 مايو 2025',
        status: 'followUp'.tr(),
        isLowRisk: false,
      ),
    ];
  }

  void _addNewScan() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const SymptomsScreen(),
      ),
    );

    if (result == true) {
      setState(() {
        _scans.insert(
          0,
          ScanModel(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            title: 'lungScan'.tr(),
            date: DateFormat('dd MMMM yyyy').format(DateTime.now()),
            status: 'lowRisk'.tr(),
            isLowRisk: true,
          ),
        );
      });
    }
  }

  void _toggleEmptyState() {
    setState(() {
      if (_scans.isEmpty) {
        _initSampleData();
      } else {
        _scans.clear();
      }
    });
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'goodMorning'.tr();
    } else if (hour < 17) {
      return 'goodAfternoon'.tr();
    } else {
      return 'goodEvening'.tr();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';

    return Scaffold(
      backgroundColor: const Color(0xFFF9F8FC),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Custom Header Row (Fully Responsive)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Greeting & Avatar (Expanded to prevent horizontal overflow)
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF5B23A3),
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              AppAssets.profile,
                              width: 22,
                              height: 22,
                              colorFilter: const ColorFilter.mode(
                                  Colors.white, BlendMode.srcIn),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'welcomeBack'.tr(),
                                style: isArabic
                                    ? GoogleFonts.cairo(
                                        fontSize: 11,
                                        color: const Color(0xFF8E8299),
                                      )
                                    : GoogleFonts.plusJakartaSans(
                                        fontSize: 11,
                                        color: const Color(0xFF8E8299),
                                      ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                _getGreeting(),
                                style: isArabic
                                    ? GoogleFonts.cairo(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFF381467),
                                      )
                                    : GoogleFonts.fraunces(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFF381467),
                                      ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 6),

                  // Actions: Language Toggle + Notification Bell
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CustomAppBarSwitcher(),
                      const SizedBox(width: 6),
                      Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFEBE6F1),
                                width: 1,
                              ),
                            ),
                            child: SvgPicture.asset(
                              AppAssets.notifications,
                              width: 18,
                              height: 18,
                            ),
                          ),
                          Positioned(
                            right: 5,
                            top: 5,
                            child: Container(
                              width: 7,
                              height: 7,
                              decoration: const BoxDecoration(
                                color: Color(0xFFC43D3D),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Main Hero Card ("ابدأ فحص أشعة جديد")
              GestureDetector(
                onTap: _addNewScan,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF5B23A3),
                        Color(0xFF3D1470),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF5B23A3).withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Text Content (Start side in AR / Right)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'nextStep'.tr(),
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.white.withValues(alpha: 0.75),
                                letterSpacing: 0.8,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'startNewScan'.tr(),
                              style: isArabic
                                  ? GoogleFonts.cairo(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    )
                                  : GoogleFonts.fraunces(
                                      fontSize: 19,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'scanSubtitle'.tr(),
                              style: TextStyle(
                                fontSize: 11.5,
                                color: Colors.white.withValues(alpha: 0.85),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 14),

                      // Lungs SVG Icon in glowing circle (End side in AR / Left)
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.2),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            AppAssets.lungs,
                            width: 32,
                            height: 32,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Quick Action Cards (2 Cards side by side)
              Row(
                children: [
                  // Card 1: Symptoms Check (فحص الأعراض)
                  Expanded(
                    child: GestureDetector(
                      onTap: _addNewScan,
                      child: Container(
                        padding: const EdgeInsets.all(14.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.03),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3EBFA),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: SvgPicture.asset(
                                AppAssets.heartBeats,
                                width: 20,
                                height: 20,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'symptomsCheck'.tr(),
                              style: isArabic
                                  ? GoogleFonts.cairo(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF381467),
                                    )
                                  : GoogleFonts.plusJakartaSans(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF381467),
                                    ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'twoMins'.tr(),
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF8E8299),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // Card 2: Risk Factors (عوامل الخطورة)
                  Expanded(
                    child: GestureDetector(
                      onTap: _addNewScan,
                      child: Container(
                        padding: const EdgeInsets.all(14.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.03),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3EBFA),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: SvgPicture.asset(
                                AppAssets.questions,
                                width: 20,
                                height: 20,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'riskFactors'.tr(),
                              style: isArabic
                                  ? GoogleFonts.cairo(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF381467),
                                    )
                                  : GoogleFonts.plusJakartaSans(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF381467),
                                    ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'riskSubtitle'.tr(),
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF8E8299),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Latest Result Card ("آخر نتيجة: حميدة")
              if (_scans.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Green Badge "1" (Start side in AR)
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE3F4EC),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: Text(
                            '1',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1D8F5F),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Text details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'latestResult'.tr(),
                              style: isArabic
                                  ? GoogleFonts.cairo(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF381467),
                                    )
                                  : GoogleFonts.plusJakartaSans(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF381467),
                                    ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'nextScanDate'.tr(),
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF8E8299),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 6),

                      // Chevron Icon (End side in AR)
                      Icon(
                        isArabic
                            ? Icons.chevron_left_rounded
                            : Icons.chevron_right_rounded,
                        color: const Color(0xFF8E8299),
                        size: 22,
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 20),

              // Section Header: "Recent Scans" ("الفحوصات الأخيرة")
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'recentScans'.tr(),
                    style: isArabic
                        ? GoogleFonts.cairo(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF381467),
                          )
                        : GoogleFonts.plusJakartaSans(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF381467),
                          ),
                  ),
                  TextButton(
                    onPressed: _toggleEmptyState,
                    child: Text(
                      'viewAll'.tr(),
                      style: isArabic
                          ? GoogleFonts.cairo(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF5B23A3),
                            )
                          : GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF5B23A3),
                            ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // DATA / EMPTY STATE LOGIC
              if (_scans.isEmpty)
                // EMPTY STATE CARD
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      vertical: 28.0, horizontal: 20.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: const Color(0xFFEBE6F1), width: 1.2),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFF3EBFA),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            AppAssets.purbleSheet,
                            width: 26,
                            height: 26,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'noRecentScans'.tr(),
                        style: isArabic
                            ? GoogleFonts.cairo(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF381467),
                              )
                            : GoogleFonts.plusJakartaSans(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF381467),
                              ),
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton.icon(
                        onPressed: _addNewScan,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5B23A3),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: const Icon(Icons.add,
                            size: 16, color: Colors.white),
                        label: Text(
                          'startFirstScan'.tr(),
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else
                // DATA STATE LIST
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _scans.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = _scans[index];
                    return Container(
                      padding: const EdgeInsets.all(14.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.02),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Document SVG Icon (purbleSheet.svg)
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3EBFA),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                AppAssets.purbleSheet,
                                width: 18,
                                height: 18,
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          // Title & Date
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: isArabic
                                      ? GoogleFonts.cairo(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: const Color(0xFF381467),
                                        )
                                      : GoogleFonts.plusJakartaSans(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: const Color(0xFF381467),
                                        ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item.date,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF8E8299),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 6),

                          // Status Tag Pill
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: item.isLowRisk
                                    ? const Color(0xFFE3F4EC)
                                    : const Color(0xFFFDF0DC),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                item.status,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.bold,
                                  color: item.isLowRisk
                                      ? const Color(0xFF1D8F5F)
                                      : const Color(0xFFB86E0A),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),

                          const SizedBox(width: 6),

                          // Chevron Icon (End side in AR)
                          Icon(
                            isArabic
                                ? Icons.chevron_left_rounded
                                : Icons.chevron_right_rounded,
                            color: const Color(0xFF8E8299),
                            size: 20,
                          ),
                        ],
                      ),
                    );
                  },
                ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),

      // Custom Bottom Navigation Bar
      bottomNavigationBar: Container(
        height: 72,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildAnimatedNavSvgItem(
              index: 0,
              svgAsset: AppAssets.home,
              label: 'navHome'.tr(),
              isArabic: isArabic,
            ),
            _buildAnimatedNavSvgItem(
              index: 1,
              svgAsset: AppAssets.time,
              label: 'navHistory'.tr(),
              isArabic: isArabic,
            ),

            // Center FAB Action Button ("Scan" / "فحص")
            GestureDetector(
              onTap: _addNewScan,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF5B23A3),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF5B23A3).withValues(alpha: 0.35),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.scan,
                        width: 22,
                        height: 22,
                        colorFilter: const ColorFilter.mode(
                            Colors.white, BlendMode.srcIn),
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'scanLabel'.tr(),
                    style: isArabic
                        ? GoogleFonts.cairo(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF5B23A3),
                          )
                        : GoogleFonts.plusJakartaSans(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF5B23A3),
                          ),
                  ),
                ],
              ),
            ),

            _buildAnimatedNavSvgItem(
              index: 3,
              svgAsset: AppAssets.sheet,
              label: 'navReports'.tr(),
              isArabic: isArabic,
            ),
            _buildAnimatedNavSvgItem(
              index: 4,
              svgAsset: AppAssets.profile,
              label: 'navProfile'.tr(),
              isArabic: isArabic,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedNavSvgItem({
    required int index,
    required String svgAsset,
    required String label,
    required bool isArabic,
  }) {
    final bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF5B23A3).withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.15 : 1.0,
              duration: const Duration(milliseconds: 250),
              child: SvgPicture.asset(
                svgAsset,
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(
                  isSelected ? const Color(0xFF5B23A3) : const Color(0xFF8E8299),
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(height: 3),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: isArabic
                  ? GoogleFonts.cairo(
                      fontSize: 10,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected
                          ? const Color(0xFF5B23A3)
                          : const Color(0xFF8E8299),
                    )
                  : GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected
                          ? const Color(0xFF5B23A3)
                          : const Color(0xFF8E8299),
                    ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}

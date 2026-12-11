import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/resources/app_assets.dart';
import '../widgets/language_button.dart';
import 'login_screen.dart';

class OnboardingModel {
  final String title;
  final String subtitle;
  final String scanText;
  final String badgeText;
  final String chip1Text;
  final String chip2Text;

  OnboardingModel({
    required this.title,
    required this.subtitle,
    required this.scanText,
    required this.badgeText,
    required this.chip1Text,
    required this.chip2Text,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext(int totalPages) {
    if (_currentPage < totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _onSkip();
    }
  }

  void _onSkip() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';

    final List<OnboardingModel> pages = [
      OnboardingModel(
        title: isArabic
            ? 'الكشف المبكر عن سرطان الرئة بالذكاء الاصطناعي'
            : 'AI-powered early detection of lung cancer',
        subtitle: isArabic
            ? 'ارفع فحصك ويقوم نموذج الذكاء الاصطناعي بمراجعته للكشف المبكر عن العلامات غير الطبيعية، ثم يقدم لك تقريراً واضحاً لمناقشته مع طبيبك.'
            : 'Upload your scan and our AI model reviews it for early signs of abnormalities, then gives you a clear report to discuss with your doctor.',
        scanText: 'SCAN · 142/310',
        badgeText: isArabic ? '✨ تحليل الذكاء الاصطناعي' : '✨ AI analysis',
        chip1Text: isArabic ? 'فحص العقد' : 'Nodule check',
        chip2Text: isArabic ? 'درجة الخطورة 1' : 'Risk score 1',
      ),
      OnboardingModel(
        title: isArabic
            ? 'تحليل فوري ودقيق للفحوصات الطبية'
            : 'Instant & Accurate Scan Analysis',
        subtitle: isArabic
            ? 'احصل على تحليلات تفصيلية خلال ثوانٍ باستخدام تقنيات التصوير الطبي المتقدمة المصممة لراحتك.'
            : 'Get detailed insights within seconds using advanced medical imaging technology designed for your peace of mind.',
        scanText: 'SCAN · 208/310',
        badgeText: isArabic ? '⚡ تقرير فوري' : '⚡ Instant analysis',
        chip1Text: isArabic ? 'دقة 99%' : '99% accuracy',
        chip2Text: isArabic ? 'تقرير سريع' : 'Fast report',
      ),
      OnboardingModel(
        title: isArabic
            ? 'تابع صحتك وابق على اطلاع دائماً'
            : 'Track Your Health & Stay Informed',
        subtitle: isArabic
            ? 'احفظ جميع تقاريرك الطبية منظمة في مكان واحد آمن وشاركها بسهولة مع مقدم الرعاية الصحية الخاص بك.'
            : 'Keep all your medical reports organized in one secure place and share them easily with your healthcare provider.',
        scanText: 'SCAN · 310/310',
        badgeText: isArabic ? '🔒 آمن 100%' : '🔒 100% Secure',
        chip1Text: isArabic ? 'بيانات مشفرة' : 'Encrypted',
        chip2Text: isArabic ? 'جاهز للطبيب' : 'Doctor ready',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        showSkip: true,
        onSkipPressed: _onSkip,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // PageView content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final item = pages[index];
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: IntrinsicHeight(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24.0, vertical: 8.0),
                              child: Column(
                                children: [
                                  const SizedBox(height: 8),

                                  // Light Purple Background Container for Image Card
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(14.0),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF3EBFA),
                                      borderRadius: BorderRadius.circular(28),
                                    ),
                                    child: Container(
                                      width: double.infinity,
                                      height: 195,
                                      padding: const EdgeInsets.all(12.0),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF221A2E),
                                        borderRadius:
                                            BorderRadius.circular(20),
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(0xFF221A2E)
                                                .withValues(alpha: 0.25),
                                            blurRadius: 16,
                                            offset: const Offset(0, 8),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          // Inner Header (Scan code & AI badge)
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                item.scanText,
                                                style: const TextStyle(
                                                  color: Color(0xFF9E92B0),
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 1.1,
                                                ),
                                              ),
                                              Flexible(
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 8,
                                                      vertical: 3),
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xFF5B23A3),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                  ),
                                                  child: Text(
                                                    item.badgeText,
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 10.5,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),

                                          const Spacer(),

                                          // Lungs Icon with Glowing Ring
                                          Container(
                                            width: 72,
                                            height: 72,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: const Color(0xFF332745),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: const Color(0xFF5B23A3)
                                                      .withValues(alpha: 0.4),
                                                  blurRadius: 18,
                                                  spreadRadius: 3,
                                                ),
                                              ],
                                            ),
                                            child: Center(
                                              child: SvgPicture.asset(
                                                AppAssets.lungs,
                                                width: 40,
                                                height: 40,
                                              ),
                                            ),
                                          ),

                                          const Spacer(),

                                          // Bottom Floating Chips
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              // Chip 1 (Nodule check)
                                              Flexible(
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 8,
                                                      vertical: 5),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      const Icon(
                                                        Icons
                                                            .check_circle_rounded,
                                                        color:
                                                            Color(0xFF1D8F5F),
                                                        size: 13,
                                                      ),
                                                      const SizedBox(width: 3),
                                                      Flexible(
                                                        child: Text(
                                                          item.chip1Text,
                                                          style:
                                                              const TextStyle(
                                                            color: Color(
                                                                0xFF221A2E),
                                                            fontSize: 10.5,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              // Chip 2 (Risk score)
                                              Flexible(
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 10,
                                                      vertical: 5),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                  ),
                                                  child: Text(
                                                    item.chip2Text,
                                                    style: const TextStyle(
                                                      color: Color(0xFF221A2E),
                                                      fontSize: 10.5,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 18),

                                  // Title Text
                                  Text(
                                    item.title,
                                    style: isArabic
                                        ? GoogleFonts.cairo(
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                            color: const Color(0xFF381467),
                                            height: 1.3,
                                          )
                                        : GoogleFonts.fraunces(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                            color: const Color(0xFF381467),
                                            height: 1.25,
                                          ),
                                    textAlign: TextAlign.center,
                                  ),

                                  const SizedBox(height: 10),

                                  // Subtitle Text
                                  Text(
                                    item.subtitle,
                                    style: isArabic
                                        ? GoogleFonts.cairo(
                                            fontSize: 13.5,
                                            color: const Color(0xFF756A83),
                                            height: 1.45,
                                          )
                                        : GoogleFonts.plusJakartaSans(
                                            fontSize: 13.5,
                                            color: const Color(0xFF756A83),
                                            height: 1.4,
                                          ),
                                    textAlign: TextAlign.center,
                                  ),

                                  const SizedBox(height: 16),

                                  // Page Indicator Dots
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(
                                      pages.length,
                                      (dotIndex) => _buildIndicatorDot(
                                        isActive: dotIndex == _currentPage,
                                      ),
                                    ),
                                  ),

                                  const Spacer(),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // Bottom Section (Get Started Button & Encryption Footer)
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Get Started / Next Button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => _onNext(pages.length),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5B23A3),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _currentPage == pages.length - 1
                                ? 'getStarted'.tr()
                                : 'next'.tr(),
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
                          const SizedBox(width: 8),
                          Icon(
                            isArabic
                                ? Icons.arrow_back_rounded
                                : Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Data Encrypted Notice
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.lock_outline_rounded,
                        size: 14,
                        color: Color(0xFF8E8299),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'dataEncrypted'.tr(),
                        style: isArabic
                            ? GoogleFonts.cairo(
                                fontSize: 12,
                                color: const Color(0xFF8E8299),
                              )
                            : GoogleFonts.plusJakartaSans(
                                fontSize: 12,
                                color: const Color(0xFF8E8299),
                              ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicatorDot({required bool isActive}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      width: isActive ? 22 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF5B23A3) : const Color(0xFFE2D9F3),
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}

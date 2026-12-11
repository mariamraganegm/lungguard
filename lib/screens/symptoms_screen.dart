import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/resources/app_colors.dart';
import '../widgets/language_button.dart';
import '../widgets/stepper_header.dart';
import 'risk_factors_screen.dart';

class SymptomsScreen extends StatefulWidget {
  const SymptomsScreen({super.key});

  @override
  State<SymptomsScreen> createState() => _SymptomsScreenState();
}

class _SymptomsScreenState extends State<SymptomsScreen> {
  // All toggles OFF by default until user clicks
  bool _cough = false;
  bool _chestPain = false;
  bool _shortnessOfBreath = false;
  bool _coughBlood = false;
  bool _weightLoss = false;
  bool _fatigue = false;

  void _onContinue() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const RiskFactorsScreen(),
      ),
    );
    if (result == true && mounted) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        leading: IconButton(
          icon: Icon(
            isArabic ? Icons.arrow_forward_rounded : Icons.arrow_back_rounded,
            color: AppColors.textDark,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            StepperHeader(
              currentStep: 0,
              title: 'step1Title'.tr(),
            ),

            const SizedBox(height: 16),

            // Step Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'symptomsQuestion'.tr(),
                      style: isArabic
                          ? GoogleFonts.cairo(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            )
                          : GoogleFonts.plusJakartaSans(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                    ),

                    const SizedBox(height: 16),

                    Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceWhite,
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
                        children: [
                          _buildSymptomRow(
                            title: 'coughTitle'.tr(),
                            subtitle: 'coughSub'.tr(),
                            icon: Icons.air_rounded,
                            value: _cough,
                            onChanged: (v) => setState(() => _cough = v),
                          ),
                          const Divider(height: 1, color: Color(0xFFF0EBF7)),
                          _buildSymptomRow(
                            title: 'chestPainTitle'.tr(),
                            subtitle: 'chestPainSub'.tr(),
                            icon: Icons.favorite_border_rounded,
                            value: _chestPain,
                            onChanged: (v) => setState(() => _chestPain = v),
                          ),
                          const Divider(height: 1, color: Color(0xFFF0EBF7)),
                          _buildSymptomRow(
                            title: 'breathTitle'.tr(),
                            subtitle: 'breathSub'.tr(),
                            icon: Icons.monitor_heart_outlined,
                            value: _shortnessOfBreath,
                            onChanged: (v) =>
                                setState(() => _shortnessOfBreath = v),
                          ),
                          const Divider(height: 1, color: Color(0xFFF0EBF7)),
                          _buildSymptomRow(
                            title: 'bloodCoughTitle'.tr(),
                            subtitle: 'bloodCoughSub'.tr(),
                            icon: Icons.water_drop_outlined,
                            value: _coughBlood,
                            onChanged: (v) => setState(() => _coughBlood = v),
                          ),
                          const Divider(height: 1, color: Color(0xFFF0EBF7)),
                          _buildSymptomRow(
                            title: 'weightLossTitle'.tr(),
                            subtitle: 'weightLossSub'.tr(),
                            icon: Icons.scale_outlined,
                            value: _weightLoss,
                            onChanged: (v) => setState(() => _weightLoss = v),
                          ),
                          const Divider(height: 1, color: Color(0xFFF0EBF7)),
                          _buildSymptomRow(
                            title: 'fatigueTitle'.tr(),
                            subtitle: 'fatigueSub'.tr(),
                            icon: Icons.battery_alert_outlined,
                            value: _fatigue,
                            onChanged: (v) => setState(() => _fatigue = v),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Warning Banner (Shown when coughing blood is active)
                    if (_coughBlood)
                      Container(
                        padding: const EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          color: AppColors.redLightBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFF5C6C6)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline_rounded,
                                color: AppColors.redDanger, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'bloodCoughWarning'.tr(),
                                style: isArabic
                                    ? GoogleFonts.cairo(
                                        fontSize: 12,
                                        color: AppColors.redDanger,
                                        fontWeight: FontWeight.bold,
                                      )
                                    : GoogleFonts.plusJakartaSans(
                                        fontSize: 12,
                                        color: AppColors.redDanger,
                                        fontWeight: FontWeight.bold,
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // Bottom Action Button ("متابعة ←" in Arabic / "Continue →" in English)
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _onContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryPurple,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'continueText'.tr(),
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSymptomRow({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.lightPurpleBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primaryPurple, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          CupertinoSwitch(
            value: value,
            activeTrackColor: AppColors.primaryPurple,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

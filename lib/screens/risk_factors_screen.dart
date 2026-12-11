import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/resources/app_colors.dart';
import '../widgets/language_button.dart';
import '../widgets/stepper_header.dart';
import 'upload_scan_screen.dart';

class RiskFactorsScreen extends StatefulWidget {
  const RiskFactorsScreen({super.key});

  @override
  State<RiskFactorsScreen> createState() => _RiskFactorsScreenState();
}

class _RiskFactorsScreenState extends State<RiskFactorsScreen> {
  // Step 2 - Risk Factors (UNSELECTED by default)
  int _smokingStatus = -1; // -1: Unselected, 0: Never, 1: Former, 2: Current
  int _packYears = 0;
  int _yearsQuit = 0;
  int _age = 50;
  bool? _familyHistory; // null: Unselected
  final Set<String> _occupations = {};

  void _onContinue() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const UploadScanScreen(),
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
              currentStep: 1,
              title: 'step2Title'.tr(),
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
                    // Smoking Section
                    _buildSectionCard(
                      title: 'smokingSection'.tr(),
                      subtitle: 'smokingRiskSub'.tr(),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              _buildOptionPill(
                                label: 'neverSmoked'.tr(),
                                isSelected: _smokingStatus == 0,
                                onTap: () => setState(() => _smokingStatus = 0),
                              ),
                              const SizedBox(width: 6),
                              _buildOptionPill(
                                label: 'formerSmoker'.tr(),
                                isSelected: _smokingStatus == 1,
                                onTap: () => setState(() => _smokingStatus = 1),
                              ),
                              const SizedBox(width: 6),
                              _buildOptionPill(
                                label: 'currentSmoker'.tr(),
                                isSelected: _smokingStatus == 2,
                                onTap: () => setState(() => _smokingStatus = 2),
                              ),
                            ],
                          ),
                          if (_smokingStatus == 1 || _smokingStatus == 2) ...[
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('packYears'.tr(),
                                    style: const TextStyle(
                                        fontSize: 12, color: AppColors.textDark)),
                                _buildCounterRow(
                                  value: _packYears,
                                  onDecrement: () => setState(() {
                                    if (_packYears > 0) _packYears--;
                                  }),
                                  onIncrement: () =>
                                      setState(() => _packYears++),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('yearsQuit'.tr(),
                                    style: const TextStyle(
                                        fontSize: 12, color: AppColors.textDark)),
                                _buildCounterRow(
                                  value: _yearsQuit,
                                  onDecrement: () => setState(() {
                                    if (_yearsQuit > 0) _yearsQuit--;
                                  }),
                                  onIncrement: () =>
                                      setState(() => _yearsQuit++),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Age Section
                    _buildSectionCard(
                      title: 'ageSection'.tr(),
                      subtitle: 'ageSub'.tr(),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.calendar_today_outlined,
                                  size: 16, color: AppColors.primaryPurple),
                              const SizedBox(width: 8),
                              Text('$_age',
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark)),
                            ],
                          ),
                          _buildCounterRow(
                            value: _age,
                            onDecrement: () => setState(() {
                              if (_age > 18) _age--;
                            }),
                            onIncrement: () => setState(() => _age++),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Family History Section
                    _buildSectionCard(
                      title: 'familyHistory'.tr(),
                      subtitle: 'familySub'.tr(),
                      child: Row(
                        children: [
                          Expanded(
                            child: _buildOptionPill(
                              label: 'no'.tr(),
                              isSelected: _familyHistory == false,
                              onTap: () =>
                                  setState(() => _familyHistory = false),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _buildOptionPill(
                              label: 'yes'.tr(),
                              isSelected: _familyHistory == true,
                              onTap: () =>
                                  setState(() => _familyHistory = true),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Occupational Exposure
                    _buildSectionCard(
                      title: 'occupationalExp'.tr(),
                      subtitle: 'selectAllApply'.tr(),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildChip('asbestos'.tr(), 'asbestos'),
                          _buildChip('diesel'.tr(), 'diesel'),
                          _buildChip('silica'.tr(), 'silica'),
                          _buildChip('radon'.tr(), 'radon'),
                          _buildChip('none'.tr(), 'none'),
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

  Widget _buildSectionCard({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          Text(subtitle,
              style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildOptionPill({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primaryPurple
                : AppColors.lightPurpleBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? AppColors.surfaceWhite
                    : AppColors.primaryPurple,
                height: 1.2,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCounterRow({
    required int value,
    required VoidCallback onDecrement,
    required VoidCallback onIncrement,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.lightPurpleBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.remove,
                size: 16, color: AppColors.primaryPurple),
            onPressed: onDecrement,
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(4),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              '$value',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
          ),
          IconButton(
            icon:
                const Icon(Icons.add, size: 16, color: AppColors.primaryPurple),
            onPressed: onIncrement,
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(4),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, String key) {
    final bool isSelected = _occupations.contains(key);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (key == 'none') {
            if (isSelected) {
              _occupations.remove('none');
            } else {
              _occupations.clear();
              _occupations.add('none');
            }
          } else {
            _occupations.remove('none');
            if (isSelected) {
              _occupations.remove(key);
            } else {
              _occupations.add(key);
            }
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryPurple : AppColors.lightPurpleBg,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: isSelected ? AppColors.surfaceWhite : AppColors.primaryPurple,
          ),
        ),
      ),
    );
  }
}

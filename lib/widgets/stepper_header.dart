import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/resources/app_colors.dart';

class StepperHeader extends StatelessWidget {
  final int currentStep; // 0, 1, 2
  final String title;

  const StepperHeader({
    super.key,
    required this.currentStep,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          // Step Title
          Text(
            title,
            style: isArabic
                ? GoogleFonts.cairo(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  )
                : GoogleFonts.fraunces(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
          ),
          const SizedBox(height: 2),
          Text(
            isArabic
                ? 'الخطوة ${currentStep + 1} من 3'
                : 'Step ${currentStep + 1} of 3',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textMuted,
            ),
          ),

          const SizedBox(height: 16),

          // Stepper Line and Circles
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStepCircle(stepIndex: 0, label: 'step1Title'.tr()),
              _buildStepLine(isActive: currentStep >= 1),
              _buildStepCircle(stepIndex: 1, label: 'step2Title'.tr()),
              _buildStepLine(isActive: currentStep >= 2),
              _buildStepCircle(stepIndex: 2, label: 'step3Title'.tr()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStepCircle({required int stepIndex, required String label}) {
    final bool isDone = currentStep > stepIndex;
    final bool isCurrent = currentStep == stepIndex;

    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDone || isCurrent
                ? AppColors.primaryPurple
                : AppColors.lightBorder,
          ),
          child: Center(
            child: isDone
                ? const Icon(Icons.check, size: 16, color: AppColors.surfaceWhite)
                : Text(
                    '${stepIndex + 1}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: isCurrent
                          ? AppColors.surfaceWhite
                          : AppColors.textMuted,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
            color: isCurrent || isDone
                ? AppColors.primaryPurple
                : AppColors.textMuted,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine({required bool isActive}) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 12.0),
        color: isActive ? AppColors.primaryPurple : AppColors.lightBorder,
      ),
    );
  }
}

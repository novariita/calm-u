import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class ProgressHeader extends StatelessWidget {
  final int currentStep;
  final int totalStep;
  final VoidCallback? onBack;

  const ProgressHeader({
    super.key,
    required this.currentStep,
    required this.totalStep,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final progress = currentStep / totalStep;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [

            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: onBack,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Daily Check-In",
                    style: AppTextStyles.title,
                  ),

                  const SizedBox(height: 4),

                  Text(
                    "Step $currentStep of $totalStep",
                    style: AppTextStyles.caption.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 22),

        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: Colors.grey.shade200,
            valueColor: const AlwaysStoppedAnimation(
              AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
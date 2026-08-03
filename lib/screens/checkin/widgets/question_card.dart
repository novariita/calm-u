import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_text_styles.dart';

class QuestionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;

  const QuestionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          AppRadius.large,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            width: 56,
            height: 56,

            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.12),
              shape: BoxShape.circle,
            ),

            child: const Icon(
              Icons.favorite_rounded,
              color: AppColors.primary,
              size: 28,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            title,
            style: AppTextStyles.headline.copyWith(
              fontSize: 24,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            subtitle,
            style: AppTextStyles.body.copyWith(
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 28),

          child,
        ],
      ),
    );
  }
}
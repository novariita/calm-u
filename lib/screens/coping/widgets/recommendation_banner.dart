import 'package:flutter/material.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_text_styles.dart';

class RecommendationBanner extends StatelessWidget {
  const RecommendationBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 24,
      ),
      decoration: BoxDecoration(
        color: const Color(0xffEAF5FC),
        borderRadius: BorderRadius.circular(
          AppRadius.large,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "💡",
            style: TextStyle(fontSize: 50),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTextStyles.body.copyWith(
                  height: 1.6,
                ),
                children: [
                  TextSpan(
                    text: "Coping yang disarankan\n",
                    style: AppTextStyles.body.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const TextSpan(
                    text: "berdasarkan kondisi kamu:",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
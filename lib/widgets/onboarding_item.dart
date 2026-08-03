import 'package:flutter/material.dart';

import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import '../models/onboarding_model.dart';

class OnboardingItem extends StatelessWidget {
  final OnboardingModel item;

  const OnboardingItem({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        children: [

          const Spacer(),

          Image.asset(
            item.image,
            height: 320,
            fit: BoxFit.contain,
          ),

          AppSpacing.s40,

          Text(
            item.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.title.copyWith(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              height: 1.25,
            ),
          ),

          AppSpacing.s20,

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              item.description,
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(
                height: 1.7,
              ),
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }
}
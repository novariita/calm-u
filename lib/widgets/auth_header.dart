import 'package:flutter/material.dart';

import '../core/colors/app_colors.dart';
import '../core/constants/app_assets.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final double logoHeight;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.logoHeight = 120,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          AppAssets.logo,
          height: logoHeight,
          fit: BoxFit.contain,
        ),

        AppSpacing.s24,

        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTextStyles.headline,
        ),

        AppSpacing.s12,

        ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 320,
          ),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.caption.copyWith(
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
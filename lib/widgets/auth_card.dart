import 'package:flutter/material.dart';

import '../core/colors/app_colors.dart';
import '../core/theme/app_radius.dart';

class AuthCard extends StatelessWidget {
  final Widget child;

  const AuthCard({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: AppColors.surface,

        borderRadius: BorderRadius.circular(
          AppRadius.large,
        ),

        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: child,
    );
  }
}
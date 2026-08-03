import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_text_styles.dart';

class EmotionCard extends StatelessWidget {
  final String image;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const EmotionCard({
    super.key,
    required this.image,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isSelected ? 1.03 : 1,
      duration: const Duration(milliseconds: 200),

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.large),
          onTap: onTap,

          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),

            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 20,
            ),

            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withOpacity(.08)
                  : Colors.white,

              borderRadius: BorderRadius.circular(
                AppRadius.large,
              ),

              border: Border.all(
                color: isSelected
                    ? AppColors.primary
                    : Colors.grey.shade300,
                width: isSelected ? 2 : 1,
              ),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.05),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),

                  width: 64,
                  height: 64,

                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary.withOpacity(.12)
                        : Colors.grey.shade100,
                    shape: BoxShape.circle,
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(10),

                    child: Image.asset(
                      image,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? AppColors.primary
                        : Colors.black87,
                  ),
                ),

                const SizedBox(height: 10),

                AnimatedOpacity(
                  duration: const Duration(milliseconds: 250),
                  opacity: isSelected ? 1 : 0,

                  child: Container(
                    width: 8,
                    height: 8,

                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
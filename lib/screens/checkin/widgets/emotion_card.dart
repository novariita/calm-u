import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_text_styles.dart';

class EmotionCard extends StatelessWidget {
  final String image;
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const EmotionCard({
    super.key,
    required this.image,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      duration: const Duration(milliseconds: 180),
      scale: selected ? 1.03 : 1,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.large),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: selected
                  ? const Color(0xffEAF8F5)
                  : Colors.white,

              borderRadius: BorderRadius.circular(18),

              border: Border.all(
                color: selected
                    ? AppColors.primary
                    : Colors.transparent,
                width: 1.8,
              ),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Image.asset(
                  image,
                  width: 56,
                  height: 56,
                ),

                const SizedBox(height: 10),

                Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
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
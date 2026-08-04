import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class StressIntensity extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const StressIntensity({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Center(
          child:Text(
            "Intensitas stres (opsional)",
            style: AppTextStyles.title.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        
        const SizedBox(height: 20),

        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 6,

            thumbShape: const RoundSliderThumbShape(
              enabledThumbRadius: 10,
            ),

            overlayShape: const RoundSliderOverlayShape(
              overlayRadius: 18,
            ),

            activeTrackColor: AppColors.primary,
            inactiveTrackColor: const Color(0xffD9E2EC),

            thumbColor: AppColors.primary,
            overlayColor: AppColors.primary.withOpacity(.15),
          ),

          child: Slider(
            min: 1,
            max: 10,
            divisions: 9,
            value: value,
            onChanged: onChanged,
          ),
        ),

        const SizedBox(height: 8),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            10,
            (index) => Text(
              "${index + 1}",
              style: AppTextStyles.caption.copyWith(
                color: Colors.grey.shade600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
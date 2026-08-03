import 'package:flutter/material.dart';

import '../core/colors/app_colors.dart';
import '../core/constants/app_assets.dart';
import '../core/theme/app_radius.dart';
import '../core/theme/app_text_styles.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final days = [
      "Mon",
      "Tue",
      "Wed",
      "Thu",
      "Fri",
      "Sat",
      "Sun",
    ];

    final moods = [
      AppAssets.calm,
      AppAssets.anxious,
      AppAssets.tired,
      AppAssets.stressed,
      AppAssets.calm,
      AppAssets.confused,
      AppAssets.calm,
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(.06),
        borderRadius: BorderRadius.circular(AppRadius.large),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              const Icon(
                Icons.insights_rounded,
                color: AppColors.primary,
              ),

              const SizedBox(width: 10),

              Text(
                "Mood Journey",
                style: AppTextStyles.title,
              ),
            ],
          ),

          const SizedBox(height: 6),

          Text(
            "Your emotional trend this week",
            style: AppTextStyles.caption.copyWith(
              color: Colors.grey.shade600,
            ),
          ),

          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              days.length,
              (index) {
                return Column(
                  children: [

                    Text(
                      days[index],
                      style: AppTextStyles.caption.copyWith(
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Image.asset(
                      moods[index],
                      width: 38,
                      height: 38,
                    ),
                  ],
                );
              },
            ),
          ),

          const SizedBox(height: 26),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [

                Image.asset(
                  AppAssets.calm,
                  width: 52,
                  height: 52,
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Overall Status",
                        style: AppTextStyles.caption,
                      ),

                      const SizedBox(height: 4),

                      Text(
                        "Calm & Positive",
                        style: AppTextStyles.title.copyWith(
                          color: AppColors.primary,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        "You've maintained a positive emotional trend this week.",
                        style: AppTextStyles.caption.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () {},

              icon: const Icon(
                Icons.arrow_forward_rounded,
                size: 18,
              ),

              label: const Text(
                "View Progress",
              ),
            ),
          ),
        ],
      ),
    );
  }
}
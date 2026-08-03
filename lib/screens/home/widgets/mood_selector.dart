import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/mood_model.dart';
import '../../../core/constants/app_assets.dart';

class MoodSelector extends StatefulWidget {
  const MoodSelector({super.key});

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  int selectedIndex = 2;

  final moods = const [
    MoodModel(
      image: AppAssets.calm,
      label: "Calm",
    ),
    MoodModel(
      image: AppAssets.anxious,
      label: "Anxious",
    ),
    MoodModel(
      image: AppAssets.tired,
      label: "Tired",
    ),
    MoodModel(
      image: AppAssets.stressed,
      label: "Stressed",
    ),
    MoodModel(
      image: AppAssets.confused,
      label: "Confused",
    ),
    MoodModel(
      image: AppAssets.overthinking,
      label: "Overthinking",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "How are you feeling today?",
          style: AppTextStyles.title,
        ),

        const SizedBox(height: 18),

        SizedBox(
          height: 110,

          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: moods.length,

            itemBuilder: (context, index) {
              final mood = moods[index];
              final isSelected = selectedIndex == index;

              return Padding(
                padding: const EdgeInsets.only(right: 14),

                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },

                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 82,

                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary.withOpacity(0.12)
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
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        AnimatedScale(
                          duration: const Duration(milliseconds: 250),
                          scale: isSelected ? 1.15 : 1,

                          child: Image.asset(
                            mood.image,
                            width: 46,
                            height: 46,
                          )
                        ),

                        const SizedBox(height: 10),

                        Text(
                          mood.label,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.caption.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? AppColors.primary
                                : Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
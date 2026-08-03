import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import 'emotion_card.dart';
import 'package:calmu/models/emotion_model.dart';

class EmotionGrid extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const EmotionGrid({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final emotions = const [
      EmotionModel(
        image: AppAssets.calm,
        title: "Calm",
      ),
      EmotionModel(
        image: AppAssets.anxious,
        title: "Anxious",
      ),
      EmotionModel(
        image: AppAssets.tired,
        title: "Tired",
      ),
      EmotionModel(
        image: AppAssets.stressed,
        title: "Stressed",
      ),
      EmotionModel(
        image: AppAssets.confused,
        title: "Confused",
      ),
      EmotionModel(
        image: AppAssets.overthinking,
        title: "Overthinking",
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: emotions.length,

      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: .95,
      ),

      itemBuilder: (context, index) {
        final emotion = emotions[index];

        return EmotionCard(
          image: emotion.image,
          title: emotion.title,
          isSelected: selectedIndex == index,
          onTap: () {
            onSelected(index);
          },
        );
      },
    );
  }
}
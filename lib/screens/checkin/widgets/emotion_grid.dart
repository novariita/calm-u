import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../models/emotion_model.dart';
import 'emotion_card.dart';

class EmotionGrid extends StatelessWidget {
  final int selectedEmotion;
  final ValueChanged<int> onSelected;

  const EmotionGrid({
    super.key,
    required this.selectedEmotion,
    required this.onSelected,
  });

  static const List<EmotionModel> emotions = [
    EmotionModel(
      image: AppAssets.calm,
      title: "Tenang",
    ),
    EmotionModel(
      image: AppAssets.anxious,
      title: "Cemas",
    ),
    EmotionModel(
      image: AppAssets.tired,
      title: "Lelah",
    ),
    EmotionModel(
      image: AppAssets.stressed,
      title: "Tertekan",
    ),
    EmotionModel(
      image: AppAssets.confused,
      title: "Bingung",
    ),
    EmotionModel(
      image: AppAssets.overthinking,
      title: "Overthinking",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: emotions.length,

      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: .82,
      ),

      itemBuilder: (context, index) {
        final emotion = emotions[index];

        return EmotionCard(
          image: emotion.image,
          title: emotion.title,
          selected: selectedEmotion == index,
          onTap: () => onSelected(index),
        );
      },
    );
  }
}
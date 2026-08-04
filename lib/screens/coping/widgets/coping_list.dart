import 'package:flutter/material.dart';

import '../../../models/coping_model.dart';
import 'coping_card.dart';

class CopingList extends StatelessWidget {
  final List<CopingModel> copingList;

  const CopingList({
    super.key,
    required this.copingList,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: copingList.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final coping = copingList[index];

        return CopingCard(
          icon: coping.icon,
          color: coping.color,
          title: coping.title,
          description: coping.description,
          onTap: () {
            // Nanti menuju Coping Detail
          },
        );
      },
    );
  }
}
import 'package:flutter/material.dart';

import '../../../models/stress_trigger_model.dart';
import 'trigger_card.dart';

class TriggerList extends StatelessWidget {
  final List<StressTriggerModel> triggers;
  final List<int> selectedIndexes;
  final ValueChanged<int> onTap;

  const TriggerList({
    super.key,
    required this.triggers,
    required this.selectedIndexes,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: triggers.length,
      separatorBuilder: (_, __) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final trigger = triggers[index];

        return TriggerCard(
          icon: trigger.icon,
          iconColor: trigger.color,
          title: trigger.title,
          selected: selectedIndexes.contains(index),
          onTap: () => onTap(index),
        );
      },
    );
  }
}
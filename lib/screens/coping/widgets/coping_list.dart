import 'package:flutter/material.dart';

import '../../../models/coping_model.dart';
import 'coping_card.dart';

class CopingList extends StatelessWidget {
  final List<CopingModel> copingList;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const CopingList({
    super.key,
    required this.copingList,
    required this.selectedIndex,
    required this.onSelected,
  });

  void _comingSoon(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Coming Soon"),
        content: const Text(
          "Fitur ini masih dalam tahap pengembangan pada versi prototype CalmU.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        /// Latihan Napas
        CopingCard(
          icon: copingList[0].icon,
          color: copingList[0].color,
          title: copingList[0].title,
          description: copingList[0].description,
          selected: selectedIndex == 0,
          onTap: () => onSelected(0),
        ),

        const SizedBox(height: 16),

        /// Coming Soon
        CopingCard(
          icon: copingList[1].icon,
          color: copingList[1].color,
          title: copingList[1].title,
          description: copingList[1].description,
          selected: false,
          onTap: () => _comingSoon(context),
        ),

        const SizedBox(height: 16),

        CopingCard(
          icon: copingList[2].icon,
          color: copingList[2].color,
          title: copingList[2].title,
          description: copingList[2].description,
          selected: false,
          onTap: () => _comingSoon(context),
        ),

        const SizedBox(height: 16),

        CopingCard(
          icon: copingList[3].icon,
          color: copingList[3].color,
          title: copingList[3].title,
          description: copingList[3].description,
          selected: false,
          onTap: () => _comingSoon(context),
        ),

      ],
    );
  }
}
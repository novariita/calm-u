import 'package:flutter/material.dart';

class MoodCard extends StatelessWidget {

  final String emoji;
  final String title;
  final bool selected;

  const MoodCard({
    super.key,
    required this.emoji,
    required this.title,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {

    return AnimatedContainer(

      duration: const Duration(milliseconds: 250),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: selected
            ? Colors.teal.shade50
            : Colors.white,

        borderRadius: BorderRadius.circular(22),

        border: Border.all(

          color: selected
              ? Colors.teal
              : Colors.grey.shade300,

        ),

      ),

      child: Column(

        children: [

          Text(
            emoji,
            style: const TextStyle(fontSize: 34),
          ),

          const SizedBox(height: 10),

          Text(title),

        ],

      ),
    );
  }
}
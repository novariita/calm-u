import 'package:flutter/material.dart';

import '../../core/colors/app_colors.dart';
import 'widgets/continue_button.dart';
import 'widgets/emotion_grid.dart';
import 'widgets/progress_header.dart';
import 'widgets/question_card.dart';

class CheckInPage extends StatefulWidget {
  const CheckInPage({super.key});

  @override
  State<CheckInPage> createState() => _CheckInPageState();
}

class _CheckInPageState extends State<CheckInPage> {

  int selectedEmotion = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              ProgressHeader(
                currentStep: 1,
                totalStep: 4,
                onBack: () {
                  Navigator.pop(context);
                },
              ),

              const SizedBox(height: 30),

              QuestionCard(
                title: "How are you feeling today?",
                subtitle:
                    "Choose the emotion that best describes your current feelings.",
                child: EmotionGrid(
                  selectedIndex: selectedEmotion,
                  onSelected: (index) {
                    setState(() {
                      selectedEmotion = index;
                    });
                  },
                ),
              ),

              const SizedBox(height: 30),

              ContinueButton(
                enabled: selectedEmotion != -1,
                onPressed: () {
                  // Next Step
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/colors/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/bottom_navbar.dart';
import 'widgets/checkin_header.dart';
import 'widgets/emotion_grid.dart';
import 'widgets/stress_intensity.dart';
import 'widgets/continue_button.dart';


class CheckInPage extends StatefulWidget {
  const CheckInPage({super.key});

  @override
  State<CheckInPage> createState() => _CheckInPageState();
}

class _CheckInPageState extends State<CheckInPage> {
  int selectedEmotion = -1;
  double stressValue = 5.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 20,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// Header
              const CheckInHeader(),

              AppSpacing.s48,

              /// Question
              Center(
                child: Text(
                  "Bagaimana perasaanmu saat ini?",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              /// Emotion Grid
              EmotionGrid(
                selectedEmotion: selectedEmotion,
                onSelected: (index) {
                  setState(() {
                    selectedEmotion = index;
                  });
                },
              ),

              const SizedBox(height: 50),

              StressIntensity(
                value: stressValue,
                onChanged: (value) {
                  setState(() {
                    stressValue = value;
                  });
                },
              ),

              const SizedBox(height: 36),

              ContinueButton(
                onPressed: () {
                  if (selectedEmotion == -1) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Silakan pilih kondisi emosimu terlebih dahulu."),
                      ),
                    );
                    return;
                  }

                  context.push('/stress-trigger');
                },
              ),

              const SizedBox(height: 20),

              /// Slider nanti
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavbar(
        currentIndex: 1,
        onTap: (index) {
          switch (index) {
            case 0:
              context.push('/home');
              break;

            case 1:
              break;

            case 2:
              context.push('/coping');
              break;

            case 3:
              context.push('/profile');
              break;
          }
        },
      ),
    );
  }
}
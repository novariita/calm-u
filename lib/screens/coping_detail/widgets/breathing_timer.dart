import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import 'breathing_circle.dart';
import 'package:go_router/go_router.dart';


class BreathingTimer extends StatefulWidget {
  const BreathingTimer({super.key});

  @override
  State<BreathingTimer> createState() => _BreathingTimerState();
}

class _BreathingTimerState extends State<BreathingTimer> {
  final List<Map<String, dynamic>> phases = [
    {
      "title": "Tarik Napas",
      "duration": 4,
      "expand": true,
    },
    {
      "title": "Tahan",
      "duration": 7,
      "expand": true,
    },
    {
      "title": "Hembuskan",
      "duration": 8,
      "expand": false,
    },
  ];

  int phaseIndex = 0;
  int count = 4;

  bool started = false;
  bool finished = false;

  Timer? timer;

  void startSession() {
    phaseIndex = 0;
    count = phases.first["duration"];

    setState(() {
      started = true;
      finished = false;
    });

    timer?.cancel();

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted) return;

        if (count > 1) {
          setState(() {
            count--;
          });
        } else {
          if (phaseIndex < phases.length - 1) {
            setState(() {
              phaseIndex++;
              count = phases[phaseIndex]["duration"];
            });
          } else {
            timer.cancel();

            setState(() {
              finished = true;
            });
          }
        }
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    if (!started) {
      return Column(
        children: [

          const BreathingCircle(
            phase: "Siap?",
            count: 0,
            expanded: false,
          ),

          const SizedBox(height: 28),

          Text(
            "Teknik Pernapasan 4–7–8",
            style: AppTextStyles.title.copyWith(
              fontSize: 20,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "Tarik napas selama 4 detik,\n"
            "tahan selama 7 detik,\n"
            "lalu hembuskan selama 8 detik.",
            textAlign: TextAlign.center,
            style: AppTextStyles.caption.copyWith(
              height: 1.6,
            ),
          ),

          const SizedBox(height: 32),

          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: startSession,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Text(
                "Mulai Sesi",
                style: AppTextStyles.button,
              ),
            ),
          ),
        ],
      );
    }

    if (finished) {
      return Column(
        children: [

          const Icon(
            Icons.check_circle_rounded,
            color: Colors.green,
            size: 90,
          ),

          const SizedBox(height: 20),

          Text(
            "Sesi Selesai 🎉",
            style: AppTextStyles.title.copyWith(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            "Semoga pikiranmu terasa\nlebih tenang sekarang.",
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(
              height: 1.6,
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                context.go('/reflection');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Text(
                "Lanjut Refleksi",
                style: AppTextStyles.button,
              ),
            ),
          ),
        ],
      );
    }

    final current = phases[phaseIndex];

    return Column(
      children: [

        LinearProgressIndicator(
          value: (phaseIndex + 1) / phases.length,
          minHeight: 8,
          borderRadius: BorderRadius.circular(10),
          backgroundColor: Colors.grey.shade200,
          color: AppColors.primary,
        ),

        const SizedBox(height: 14),

        Text(
          "Tahap ${phaseIndex + 1} dari ${phases.length}",
          style: AppTextStyles.caption,
        ),

        const SizedBox(height: 30),

        BreathingCircle(
          phase: current["title"],
          count: count,
          expanded: current["expand"],
        ),
      ],
    );
  }
}
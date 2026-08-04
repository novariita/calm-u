import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/colors/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/stress_trigger_model.dart';
import '../../widgets/bottom_navbar.dart';
import 'widgets/stress_trigger_header.dart';
import 'widgets/trigger_list.dart';
import 'widgets/next_button.dart';

class StressTriggerPage extends StatefulWidget {
  const StressTriggerPage({super.key});

  @override
  State<StressTriggerPage> createState() => _StressTriggerPageState();
}

class _StressTriggerPageState extends State<StressTriggerPage> {

  final List<int> selectedTriggers = [];

  final List<StressTriggerModel> triggers = const [

    StressTriggerModel(
      icon: Icons.assignment_outlined,
      color: Color(0xffFF6B35),
      title: "Tugas & Deadline",
    ),

    StressTriggerModel(
      icon: Icons.school_outlined,
      color: Color(0xffFFB000),
      title: "Ujian / Kuis",
    ),

    StressTriggerModel(
      icon: Icons.edit_note_outlined,
      color: Color(0xff4F7DFF),
      title: "Revisi / Presentasi",
    ),

    StressTriggerModel(
      icon: Icons.computer_outlined,
      color: Color(0xff39C0D4),
      title: "Praktik / Magang / Skripsi",
    ),

    StressTriggerModel(
      icon: Icons.mark_email_unread_outlined,
      color: Color(0xffFF8A3D),
      title: "Adaptasi Lingkungan / Homesick",
    ),

    StressTriggerModel(
      icon: Icons.grid_view_rounded,
      color: Color(0xff43C6AC),
      title: "Manajemen Waktu / Prioritas",
    ),

    StressTriggerModel(
      icon: Icons.workspace_premium_outlined,
      color: Color(0xffF4B740),
      title: "Tekanan Nilai / Ekspektasi",
    ),
  ];

  void toggleTrigger(int index) {
    setState(() {
      if (selectedTriggers.contains(index)) {
        selectedTriggers.remove(index);
      } else {
        if (selectedTriggers.length < 3) {
          selectedTriggers.add(index);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                "Maksimal memilih 3 pemicu stres.",
              ),
            ),
          );
        }
      }
    });
  }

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

              const StressTriggerHeader(),

              AppSpacing.s48,

              Center(
                child: Column(
                  children: [
                    Text(
                      "Apa sumber tekanan utama yang\nsedang kamu alami?",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                        height: 1.35,
                        color: AppColors.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "(Pilih 1–3)",
                      style: AppTextStyles.caption.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              TriggerList(
                triggers: triggers,
                selectedIndexes: selectedTriggers,
                onTap: toggleTrigger,
              ),

              const SizedBox(height: 36),

              NextButton(
                onPressed: () {

                  if (selectedTriggers.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Silakan pilih minimal satu pemicu stres.",
                        ),
                      ),
                    );
                    return;
                  }

                  context.push('/coping');
                },
              ),

              const SizedBox(height: 20),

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
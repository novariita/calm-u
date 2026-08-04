import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/colors/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/bottom_navbar.dart';
import 'widgets/breathing_timer.dart';
import 'widgets/coping_detail_header.dart';

class CopingDetailPage extends StatelessWidget {
  const CopingDetailPage({super.key});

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
            children: [

              const CopingDetailHeader(
                title: "Latihan Napas",
              ),

              AppSpacing.s24,

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.04),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [

                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: const Color(0xffEAF8FC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.air,
                        size: 38,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Text(
                      "Latihan Napas 2 Menit",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.title.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Teknik pernapasan 4–7–8 membantu\n"
                      "menenangkan pikiran dan mengurangi stres.",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.caption.copyWith(
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),

              AppSpacing.s32,

              const BreathingTimer(),

              const SizedBox(height: 30),

            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavbar(
        currentIndex: 2,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/home');
              break;

            case 1:
              context.go('/check-in');
              break;

            case 2:
              break;

            case 3:
              context.go('/profile');
              break;
          }
        },
      ),
    );
  }
}
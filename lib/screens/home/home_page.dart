import 'package:flutter/material.dart';

import '../../core/colors/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../widgets/bottom_navbar.dart';
import 'widgets/checkin_card.dart';
import 'widgets/home_header.dart';
import 'widgets/mood_selector.dart';
import '../../widgets/quick_menu_card.dart';
import '../../widgets/progress_card.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/statistic_card.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const HomeHeader(),

              AppSpacing.s32,

              const MoodSelector(),

              AppSpacing.s32,

              const CheckInCard(),

              AppSpacing.s32,

              Text(
                "Quick Access",
                style: AppTextStyles.title,
              ),

              AppSpacing.s20,

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: .95,
                children: [
                  QuickMenuCard(
                    icon: Icons.favorite_rounded,
                    title: "Check-In",
                    subtitle: "Start now",
                    color: const Color(0xff2E8B7A),
                    onTap: () {},
                  ),

                  QuickMenuCard(
                    icon: Icons.psychology_alt_rounded,
                    title: "Coping",
                    subtitle: "Recommendations",
                    color: const Color(0xff5C9EFF),
                    onTap: () {},
                  ),

                  QuickMenuCard(
                    icon: Icons.menu_book_rounded,
                    title: "Reflection",
                    subtitle: "Daily journal",
                    color: const Color(0xffF59E0B),
                    onTap: () {},
                  ),

                  QuickMenuCard(
                    icon: Icons.insights_rounded,
                    title: "Progress",
                    subtitle: "View report",
                    color: const Color(0xffA855F7),
                    onTap: () {},
                  ),
                ],
              ),

              AppSpacing.s32,

              const ProgressCard(),

              AppSpacing.s32,

              const StatisticCard(),

              const SizedBox(height: 30),

            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavbar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              break;

            case 1:
              context.push('/check-in');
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
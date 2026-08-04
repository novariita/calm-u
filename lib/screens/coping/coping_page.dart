import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/colors/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../models/coping_model.dart';
import '../../widgets/bottom_navbar.dart';
import 'widgets/coping_header.dart';
import 'widgets/coping_list.dart';
import 'widgets/recommendation_banner.dart';
import 'widgets/start_coping_button.dart';

class CopingPage extends StatefulWidget {
  const CopingPage({super.key});

  @override
  State<CopingPage> createState() => _CopingPageState();
}

class _CopingPageState extends State<CopingPage> {
  int selectedIndex = -1;

  final List<CopingModel> copingList = const [
    CopingModel(
      icon: Icons.air,
      color: Color(0xff4FC3F7),
      title: "Latihan Napas 2 Menit",
      description: "Tenangkan pikiran dengan teknik pernapasan 4–7–8.",
      duration: 2,
    ),
    CopingModel(
      icon: Icons.coffee_outlined,
      color: Color(0xffF4A261),
      title: "Jeda Terarah (5 Menit)",
      description: "Istirahat singkat untuk mengurangi beban mental.",
      duration: 5,
    ),
    CopingModel(
      icon: Icons.checklist_rounded,
      color: Color(0xff81C784),
      title: "Susun Prioritas Cepat",
      description: "Fokus pada tiga tugas utama hari ini.",
      duration: 3,
    ),
    CopingModel(
      icon: Icons.spa_outlined,
      color: Color(0xff9C6ADE),
      title: "Relaksasi Otot Progresif",
      description: "Lepaskan ketegangan tubuh secara bertahap.",
      duration: 5,
    ),
  ];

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

              const CopingHeader(),

              AppSpacing.s24,

              const RecommendationBanner(),

              AppSpacing.s24,

              CopingList(
                copingList: copingList,
                selectedIndex: selectedIndex,
                onSelected: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
              ),

              AppSpacing.s32,

              StartCopingButton(
                onPressed: () {

                  if (selectedIndex == -1) {

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Silakan pilih coping terlebih dahulu.",
                        ),
                      ),
                    );

                    return;
                  }

                  context.push('/coping-detail');
                },
              ),

              const SizedBox(height: 12),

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
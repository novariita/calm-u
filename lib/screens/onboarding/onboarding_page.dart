import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/colors/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/onboarding_data.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/onboarding_item.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController controller = PageController();

  int currentPage = 0;

  bool get lastPage => currentPage == onboardingData.length - 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Column(
          children: [

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),

              child: Align(
                alignment: Alignment.centerRight,

                child: TextButton(
                  onPressed: () {
                    context.go('/login');
                  },

                  child: const Text("Skip"),
                ),
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: controller,

                itemCount: onboardingData.length,

                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },

                itemBuilder: (_, index) {
                  return OnboardingItem(
                    item: onboardingData[index],
                  );
                },
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingData.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),

                  margin: const EdgeInsets.symmetric(horizontal: 4),

                  width: currentPage == index ? 24 : 8,

                  height: 8,

                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? AppColors.primary
                        : Colors.grey.shade300,

                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),

            AppSpacing.s32,

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),

              child: CustomButton(
                text: lastPage ? "Get Started" : "Next",

                onPressed: () {
                  if (lastPage) {
                    context.go('/login');
                  } else {
                    controller.nextPage(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
            ),

            AppSpacing.s32,
          ],
        ),
      ),
    );
  }
}
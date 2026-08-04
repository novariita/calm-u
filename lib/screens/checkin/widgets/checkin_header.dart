import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class CheckInHeader extends StatelessWidget {
  const CheckInHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: Stack(
        alignment: Alignment.center,

        children: [

          /// LEFT
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xffEEF6FD),
                shape: BoxShape.circle,
              ),

              child: IconButton(
                splashRadius: 20,
                onPressed: () => context.pop(),
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 18,
                  color: Color(0xff2D3559),
                ),
              ),
            ),
          ),

          /// CENTER TITLE
          Positioned(
            top: 54,
            left: 70,
            right: 70,
            child: Column(
              children: [
                Text(
                  "Check-in",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.headline.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  "Kondisi Emosional",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.headline.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          /// RIGHT
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              width: 46,
              height: 46,
              decoration: const BoxDecoration(
                color: Color(0xff2EA8C7),
                shape: BoxShape.circle,
              ),

              child: const Icon(
                Icons.person,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
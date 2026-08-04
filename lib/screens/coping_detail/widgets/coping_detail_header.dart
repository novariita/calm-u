import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_text_styles.dart';

class CopingDetailHeader extends StatelessWidget {
  final String title;

  const CopingDetailHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: Stack(
        children: [

          /// Back Button
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              width: 46,
              height: 46,
              decoration: const BoxDecoration(
                color: Color(0xffEEF6FD),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 18,
                  color: Color(0xff2D3559),
                ),
              ),
            ),
          ),

          /// Title
          Positioned(
            top: 18,
            left: 60,
            right: 60,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.headline.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../../../core/theme/app_text_styles.dart';

class CopingCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String description;
  final bool selected;
  final VoidCallback onTap;

  const CopingCard({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        focusColor: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          constraints: const BoxConstraints(
            minHeight: 108,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFFF0FAFF)
                : Colors.white,

            borderRadius: BorderRadius.circular(18),

            border: Border.all(
              color: selected
                  ? const Color(0xFF2EA8C7)
                  : const Color(0xFFF1F5F9),
              width: selected ? 2 : 1,
            ),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              /// Icon
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                color: selected
                  ? const Color(0xFFD9F3FA)
                  : color.withOpacity(.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  color:  selected
                          ? const Color(0xFF2EA8C7)
                          : color,
                  size: 30,
                ),
              ),

              const SizedBox(width: 18),

              /// Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1F2937),
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      description,
                      style: AppTextStyles.caption.copyWith(
                        fontSize: 14,
                        height: 1.45,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              Icon(
                Icons.chevron_right_rounded,
                color: selected
                    ? const Color(0xFF2EA8C7)
                    : const Color(0xFF94A3B8),
                size: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
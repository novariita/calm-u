import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../core/colors/app_colors.dart';
import '../core/theme/app_radius.dart';
import '../core/theme/app_text_styles.dart';

class DatePickerField extends StatelessWidget {
  final String label;
  final String hint;
  final DateTime? selectedDate;
  final ValueChanged<DateTime>? onDateSelected;
  final String? errorText;

  const DatePickerField({
    super.key,
    required this.label,
    required this.hint,
    this.selectedDate,
    this.onDateSelected,
    this.errorText,
  });

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime(2005),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      onDateSelected?.call(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.body.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 8),

        InkWell(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          onTap: () => _selectDate(context),

          child: InputDecorator(
            decoration: InputDecoration(
              hintText: hint,
              errorText: errorText,

              prefixIcon: const Icon(
                Icons.calendar_month_outlined,
                color: AppColors.primary,
              ),

              filled: true,
              fillColor: Colors.white,

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  AppRadius.medium,
                ),
                borderSide: BorderSide.none,
              ),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  AppRadius.medium,
                ),
                borderSide: const BorderSide(
                  color: AppColors.border,
                ),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  AppRadius.medium,
                ),
                borderSide: const BorderSide(
                  color: AppColors.primary,
                  width: 2,
                ),
              ),
            ),

            child: Text(
              selectedDate == null
                  ? hint
                  : DateFormat('dd MMMM yyyy').format(selectedDate!),
              style: selectedDate == null
                  ? AppTextStyles.caption
                  : AppTextStyles.body,
            ),
          ),
        ),
      ],
    );
  }
}
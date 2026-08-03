import 'package:flutter/material.dart';

import '../../core/colors/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../widgets/auth_card.dart';
import '../../widgets/auth_header.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/date_picker_field.dart';

class ProfileSetupPage extends StatefulWidget {
  const ProfileSetupPage({super.key});

  @override
  State<ProfileSetupPage> createState() => _ProfileSetupPageState();
}

class _ProfileSetupPageState extends State<ProfileSetupPage> {

  String? gender;
  String? semester;
  DateTime? birthDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 20,
          ),

          child: Column(
            children: [

              const AuthHeader(
                logoHeight: 90,
                title: "Complete Your Profile",
                subtitle:
                    "Help us personalize your CalmU experience.",
              ),

              AppSpacing.s32,

              AuthCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    Center(
                      child: Column(
                        children: [

                          CircleAvatar(
                            radius: 55,
                            backgroundColor: Colors.grey.shade200,
                            child: Icon(
                              Icons.add_a_photo_outlined,
                              color: Colors.grey.shade600,
                              size: 34,
                            ),
                          ),

                          const SizedBox(height: 10),

                          TextButton(
                            onPressed: () {},
                            child: const Text("Upload Photo"),
                          ),
                        ],
                      ),
                    ),

                    AppSpacing.s24,

                    const CustomTextField(
                      label: "Phone Number",
                      hint: "Enter your phone number",
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),

                    AppSpacing.s20,

                    const CustomTextField(
                      label: "Student ID (NIM)",
                      hint: "Enter your student ID",
                      icon: Icons.badge_outlined,
                    ),

                    AppSpacing.s20,

                    const CustomTextField(
                      label: "University",
                      hint: "Enter your university",
                      icon: Icons.school_outlined,
                    ),

                    AppSpacing.s20,

                    const CustomTextField(
                      label: "Faculty",
                      hint: "Enter your faculty",
                      icon: Icons.account_balance_outlined,
                    ),

                    AppSpacing.s20,

                    const CustomTextField(
                      label: "Study Program",
                      hint: "Enter your study program",
                      icon: Icons.menu_book_outlined,
                    ),

                    AppSpacing.s20,

                    CustomDropdown<String>(
                      label: "Semester",
                      hint: "Select semester",
                      value: semester,

                      onChanged: (value) {
                        setState(() {
                          semester = value;
                        });
                      },

                      items: List.generate(
                        8,
                        (index) => DropdownMenuItem(
                          value: "${index + 1}",
                          child: Text(
                            "Semester ${index + 1}",
                          ),
                        ),
                      ),
                    ),

                    AppSpacing.s20,

                    CustomDropdown<String>(
                      label: "Gender",
                      hint: "Select gender",
                      value: gender,

                      onChanged: (value) {
                        setState(() {
                          gender = value;
                        });
                      },

                      items: const [
                        DropdownMenuItem(
                          value: "Male",
                          child: Text("Male"),
                        ),
                        DropdownMenuItem(
                          value: "Female",
                          child: Text("Female"),
                        ),
                      ],
                    ),

                    AppSpacing.s20,

                    DatePickerField(
                      label: "Date of Birth",
                      hint: "Select your birth date",
                      selectedDate: birthDate,

                      onDateSelected: (date) {
                        setState(() {
                          birthDate = date;
                        });
                      },
                    ),

                    AppSpacing.s32,

                    CustomButton(
                      text: "Finish",

                      onPressed: () {
                        // TODO:
                        // context.go('/home');
                      },
                    ),
                  ],
                ),
              ),

              AppSpacing.s24,
            ],
          ),
        ),
      ),
    );
  }
}
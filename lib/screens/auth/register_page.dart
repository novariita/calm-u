import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/colors/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/auth_card.dart';
import '../../widgets/auth_header.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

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
              const AuthHeader(
                logoHeight: 100,
                title: "Create Account",
                subtitle:
                    "Start your emotional wellness journey with CalmU.",
              ),

              AppSpacing.s32,

              AuthCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const CustomTextField(
                      label: "Full Name",
                      hint: "Enter your full name",
                      icon: Icons.person_outline,
                    ),

                    AppSpacing.s20,

                    const CustomTextField(
                      label: "Email Address",
                      hint: "Enter your email",
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    AppSpacing.s20,

                    const CustomTextField(
                      label: "Password",
                      hint: "Create your password",
                      icon: Icons.lock_outline,
                      obscureText: true,
                    ),

                    AppSpacing.s20,

                    const CustomTextField(
                      label: "Confirm Password",
                      hint: "Confirm your password",
                      icon: Icons.lock_outline,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                    ),

                    AppSpacing.s32,

                    CustomButton(
                      text: "Continue",
                      onPressed: () {
                        context.push('/profile-setup');
                      },
                    ),
                  ],
                ),
              ),

              AppSpacing.s24,

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: AppTextStyles.body,
                  ),

                  TextButton(
                    onPressed: () {
                      context.pop();
                    },

                    child: Text(
                      "Login",
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/colors/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/auth_card.dart';
import '../../widgets/auth_header.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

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
                title: "Welcome Back",
                subtitle:
                    "Continue your emotional wellness journey with CalmU.",
              ),

              AppSpacing.s32,

              AuthCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const CustomTextField(
                      label: "Email Address",
                      hint: "Enter your email",
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    AppSpacing.s20,

                    const CustomTextField(
                      label: "Password",
                      hint: "Enter your password",
                      icon: Icons.lock_outline,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                    ),

                    const SizedBox(height: 8),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          "Forgot Password?",
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    AppSpacing.s16,

                    CustomButton(
                      text: "Login",
                      onPressed: () {
                        context.go('/home');
                      },
                    ),

                    AppSpacing.s24,

                    Row(
                      children: [
                        const Expanded(
                          child: Divider(
                            color: AppColors.border,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            "OR",
                            style: AppTextStyles.caption,
                          ),
                        ),

                        const Expanded(
                          child: Divider(
                            color: AppColors.border,
                          ),
                        ),
                      ],
                    ),

                    AppSpacing.s24,

                    SizedBox(
                      height: 56,
                      child: OutlinedButton.icon(
                        onPressed: () {},

                        icon: const Icon(
                          Icons.g_mobiledata,
                          size: 34,
                          color: AppColors.primary,
                        ),

                        label: Text(
                          "Continue with Google",
                          style: AppTextStyles.body,
                        ),

                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,

                          side: const BorderSide(
                            color: AppColors.border,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              AppSpacing.s24,

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: AppTextStyles.body,
                  ),

                  TextButton(
                    onPressed: () {
                      context.push('/register');
                    },

                    child: Text(
                      "Create Account",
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
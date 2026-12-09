import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/utils/app_validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_toast.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/brand_logo_badge.dart';

/// Sign-in form section wired to [AuthCubit] for validation, submission,
/// error feedback, and post-auth routing.
class SignInFormSection extends StatefulWidget {
  const SignInFormSection({super.key});

  @override
  State<SignInFormSection> createState() => _SignInFormSectionState();
}

class _SignInFormSectionState extends State<SignInFormSection> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().signIn(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  void _handleAuthState(BuildContext context, AuthState state) {
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;

    if (state is AuthError) {
      AppToast.showError(context, state.message);
      return;
    }

    if (state is AuthSuccess && state.user != null) {
      final destination = state.user!.hasCompletedWorkProfile
          ? AppRoutes.homeName
          : AppRoutes.workProfileName;
      context.goNamed(destination);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: _handleAuthState,
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.pageMargin.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 56.h),
                  Row(
                    children: [
                      const BrandLogoBadge(
                        size: 36,
                        borderRadius: AppRadius.md,
                        backgroundColor: AppColors.primary,
                        iconColor: AppColors.accent,
                      ),
                      SizedBox(width: AppSpacing.gutterSm.w),
                      Text(
                        AppConfig.appName,
                        style: AppTextStyle.titleMd.copyWith(
                          color: AppColors.onSurface,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.gutterLg.h),
                  Text(
                    'Good to see you\nagain.',
                    style: AppTextStyle.displayLg,
                  ),
                  SizedBox(height: AppSpacing.gutterSm.h),
                  Text(
                    'Sign in to check in on your workload.',
                    style: AppTextStyle.bodyMd,
                  ),
                  SizedBox(height: AppSpacing.gutterXl.h),
                  AppTextField(
                    controller: _emailController,
                    label: 'Work email',
                    hintText: 'name@company.com',
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    enabled: !isLoading,
                    validator: AppValidators.email,
                  ),
                  SizedBox(height: AppSpacing.gutterMd.h),
                  AppTextField(
                    controller: _passwordController,
                    label: 'Password',
                    hintText: '••••••••••',
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    enabled: !isLoading,
                    validator: AppValidators.password,
                    onFieldSubmitted: (_) => _submit(),
                  ),
                  SizedBox(height: AppSpacing.gutterSm.h),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: isLoading
                          ? null
                          : () => context.pushNamed(AppRoutes.forgotPasswordName),
                      child: Text(
                        'Forgot password?',
                        style: AppTextStyle.labelMd.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.gutterMd.h),
                  AppButton(
                    label: 'Sign in',
                    isLoading: isLoading,
                    onPressed: _submit,
                  ),
                  SizedBox(height: AppSpacing.gutterLg.h),
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'New to ${AppConfig.appName}? ',
                          style: AppTextStyle.bodyMd,
                        ),
                        GestureDetector(
                          onTap: isLoading
                              ? null
                              : () => context.pushNamed(
                                  AppRoutes.createAccountName,
                                ),
                          child: Text(
                            'Create an account',
                            style: AppTextStyle.labelMd.copyWith(
                              color: AppColors.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSpacing.gutterLg.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

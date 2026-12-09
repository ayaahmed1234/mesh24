import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/utils/app_validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_toast.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

/// Forgot-password form section wired to [AuthCubit] for email validation,
/// reset link submission, and returning to Sign in with a success toast.
class ForgotPasswordFormSection extends StatefulWidget {
  const ForgotPasswordFormSection({super.key});

  @override
  State<ForgotPasswordFormSection> createState() =>
      _ForgotPasswordFormSectionState();
}

class _ForgotPasswordFormSectionState extends State<ForgotPasswordFormSection> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().forgotPassword(
      email: _emailController.text.trim(),
    );
  }

  void _handleAuthState(BuildContext context, AuthState state) {
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;

    if (state is AuthError) {
      AppToast.showError(context, state.message);
      return;
    }

    if (state is AuthSuccess && state.message != null) {
      AppToast.showSuccess(context, state.message!);
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: _handleAuthState,
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.pageMargin.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppSpacing.gutterSm.h),
                  IconButton(
                    onPressed: isLoading ? null : () => context.pop(),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      Icons.arrow_back,
                      color: AppColors.primary,
                      size: 22.sp,
                    ),
                  ),
                  SizedBox(height: AppSpacing.gutterLg.h),
                  Text(
                    'Reset your password',
                    style: AppTextStyle.headlineLg,
                  ),
                  SizedBox(height: AppSpacing.gutterSm.h),
                  Text(
                    "Enter your work email and we'll send you a link to set a new password.",
                    style: AppTextStyle.bodyMd,
                  ),
                  SizedBox(height: AppSpacing.gutterXl.h),
                  AppTextField(
                    controller: _emailController,
                    label: 'Work email',
                    hintText: 'name@company.com',
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                    enabled: !isLoading,
                    validator: AppValidators.email,
                    onFieldSubmitted: (_) => _submit(),
                  ),
                  SizedBox(height: AppSpacing.gutterMd.h),
                  AppCard(
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: AppColors.onSurfaceVariant,
                          size: 18.sp,
                        ),
                        SizedBox(width: AppSpacing.gutterSm.w),
                        Expanded(
                          child: Text(
                            'The link works for 30 minutes.',
                            style: AppTextStyle.bodyMd,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  AppButton(
                    label: 'Send reset link',
                    isLoading: isLoading,
                    onPressed: _submit,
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

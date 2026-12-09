import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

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
import '../widgets/terms_agreement_row.dart';

/// Create-account form section wired to [AuthCubit] with field validation,
/// password confirmation, and terms agreement.
class CreateAccountFormSection extends StatefulWidget {
  const CreateAccountFormSection({super.key});

  @override
  State<CreateAccountFormSection> createState() =>
      _CreateAccountFormSectionState();
}

class _CreateAccountFormSectionState extends State<CreateAccountFormSection> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _agreedToTerms = false;
  String? _termsError;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    final isFormValid = _formKey.currentState?.validate() ?? false;
    if (!_agreedToTerms) {
      setState(() {
        _termsError = 'Please agree to the Terms and Privacy Policy.';
      });
    }
    if (!isFormValid || !_agreedToTerms) return;

    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().createAccount(
      fullName: _fullNameController.text.trim(),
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
      context.goNamed(AppRoutes.workProfileName);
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
                    'Create your account',
                    style: AppTextStyle.headlineLg,
                  ),
                  SizedBox(height: AppSpacing.gutterSm.h),
                  Text(
                    'Your results stay private to you.',
                    style: AppTextStyle.bodyMd,
                  ),
                  SizedBox(height: AppSpacing.gutterLg.h),
                  AppTextField(
                    controller: _fullNameController,
                    label: 'Full name',
                    hintText: 'Sara Ahmed',
                    textInputAction: TextInputAction.next,
                    enabled: !isLoading,
                    validator: AppValidators.fullName,
                  ),
                  SizedBox(height: AppSpacing.gutterMd.h),
                  AppTextField(
                    controller: _emailController,
                    label: 'Work email',
                    hintText: 'sara@company.com',
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    enabled: !isLoading,
                    validator: AppValidators.email,
                  ),
                  SizedBox(height: AppSpacing.gutterMd.h),
                  AppTextField(
                    controller: _passwordController,
                    label: 'Password',
                    hintText: '••••••••',
                    obscureText: true,
                    textInputAction: TextInputAction.next,
                    enabled: !isLoading,
                    validator: AppValidators.password,
                  ),
                  SizedBox(height: AppSpacing.gutterMd.h),
                  AppTextField(
                    controller: _confirmPasswordController,
                    label: 'Confirm password',
                    hintText: '••••••••',
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    enabled: !isLoading,
                    validator: (value) => AppValidators.confirmPassword(
                      value,
                      _passwordController.text,
                    ),
                    onFieldSubmitted: (_) => _submit(),
                  ),
                  SizedBox(height: AppSpacing.gutterMd.h),
                  TermsAgreementRow(
                    agreed: _agreedToTerms,
                    enabled: !isLoading,
                    errorText: _termsError,
                    onChanged: (value) {
                      setState(() {
                        _agreedToTerms = value;
                        if (value) _termsError = null;
                      });
                    },
                  ),
                  SizedBox(height: AppSpacing.gutterLg.h),
                  AppButton(
                    label: 'Create account',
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
                          'Already have an account? ',
                          style: AppTextStyle.bodyMd,
                        ),
                        GestureDetector(
                          onTap: isLoading ? null : () => context.pop(),
                          child: Text(
                            'Sign in',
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

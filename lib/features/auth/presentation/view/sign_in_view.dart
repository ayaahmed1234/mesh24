import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/widgets/app_button.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Sign in placeholder', style: AppTextStyle.headlineMd),
            const SizedBox(height: AppSpacing.gutterLg),
            AppButton(
              label: 'Sign in',
              onPressed: () => context.goNamed(AppRoutes.homeName),
            ),
            const SizedBox(height: AppSpacing.gutterSm),
            AppButton(
              label: 'Create account',
              variant: AppButtonVariant.outlined,
              onPressed: () => context.pushNamed(AppRoutes.createAccountName),
            ),
          ],
        ),
      ),
    );
  }
}

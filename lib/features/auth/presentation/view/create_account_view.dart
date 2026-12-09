import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/widgets/app_button.dart';

class CreateAccountView extends StatelessWidget {
  const CreateAccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create account')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Create account placeholder', style: AppTextStyle.headlineMd),
            const SizedBox(height: AppSpacing.gutterLg),
            AppButton(
              label: 'Continue to work profile',
              onPressed: () => context.goNamed(AppRoutes.workProfileName),
            ),
          ],
        ),
      ),
    );
  }
}

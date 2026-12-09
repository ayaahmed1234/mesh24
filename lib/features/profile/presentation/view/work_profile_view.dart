import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/widgets/app_button.dart';

class WorkProfileView extends StatelessWidget {
  const WorkProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Work profile')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Work profile placeholder', style: AppTextStyle.headlineMd),
            const SizedBox(height: AppSpacing.gutterLg),
            AppButton(
              label: 'Save profile',
              onPressed: () => context.goNamed(AppRoutes.homeName),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/widgets/app_button.dart';

class CalculatingView extends StatelessWidget {
  const CalculatingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Calculating placeholder', style: AppTextStyle.headlineMd),
            const SizedBox(height: AppSpacing.gutterLg),
            AppButton(
              label: 'View result',
              onPressed: () => context.goNamed(AppRoutes.resultName),
            ),
          ],
        ),
      ),
    );
  }
}

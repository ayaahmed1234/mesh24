import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/widgets/app_empty_state_widget.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your estimate')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error placeholder', style: AppTextStyle.labelSm),
            const SizedBox(height: AppSpacing.gutterSm),
            const AppEmptyStateWidget(
              icon: Icons.error_outline_rounded,
              title: "We couldn't get your estimate",
              description:
                  "Something went wrong on our side. Your check-in is saved, so you won't lose it.",
            ),
          ],
        ),
      ),
    );
  }
}

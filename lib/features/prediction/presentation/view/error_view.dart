import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_empty_state_widget.dart';

/// Placeholder error screen shown when prediction calculation fails.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your estimate')),
      body: AppEmptyStateWidget(
        icon: Icons.error_outline_rounded,
        iconBackgroundColor: AppColors.increaseSoft,
        iconColor: AppColors.increase,
        title: "We couldn't get your estimate",
        description:
            "Something went wrong on our side. Your check-in is saved, so you won't lose it.",
        primaryButtonLabel: 'Try again',
        onPrimaryPressed: () => context.goNamed(AppRoutes.weeklyCheckInName),
        secondaryButtonLabel: 'Back to home',
        onSecondaryPressed: () => context.goNamed(AppRoutes.homeName),
      ),
    );
  }
}

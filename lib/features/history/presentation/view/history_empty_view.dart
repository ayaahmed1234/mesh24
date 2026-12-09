import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_empty_state_widget.dart';

class HistoryEmptyView extends StatelessWidget {
  const HistoryEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your history')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        child: AppEmptyStateWidget(
          title: 'Your first estimate is one check-in away',
          description:
              'After each weekly check-in, your estimates will appear here.',
          primaryButtonLabel: 'Start check-in',
          onPrimaryPressed: () => context.goNamed(AppRoutes.weeklyCheckInName),
        ),
      ),
    );
  }
}

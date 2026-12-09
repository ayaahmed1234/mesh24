import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_empty_state_widget.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../cubit/check_in_cubit.dart';
import '../cubit/check_in_state.dart';

class WeeklyCheckInView extends StatelessWidget {
  const WeeklyCheckInView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weekly check-in')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        child: BlocBuilder<CheckInCubit, CheckInState>(
          builder: (context, state) {
            if (state is CheckInLoading) {
              return const AppShimmerCard(height: 180);
            }

            if (state is CheckInSuccess && state.availability.isLocked) {
              final nextDate = state.availability.nextOpenDate
                  .toLocal()
                  .toString()
                  .split(' ')
                  .first;
              return AppEmptyStateWidget(
                icon: Icons.lock_outline_rounded,
                title: 'Check-in is locked',
                description: state.availability.hasSubmittedThisWeek
                    ? "You've already submitted this week's check-in. Next window opens on $nextDate."
                    : 'Weekly check-in opens Thursday to Saturday. Next opening: $nextDate.',
                primaryButtonLabel: 'Back to home',
                onPrimaryPressed: () => context.goNamed(AppRoutes.homeName),
              );
            }

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Weekly check-in placeholder (Open)',
                  style: AppTextStyle.headlineMd,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.gutterLg),
                AppButton(
                  label: 'See my estimate',
                  onPressed: () => context.pushNamed(AppRoutes.calculatingName),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

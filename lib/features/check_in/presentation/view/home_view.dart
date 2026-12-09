import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../cubit/check_in_cubit.dart';
import '../cubit/check_in_state.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        child: BlocBuilder<CheckInCubit, CheckInState>(
          builder: (context, state) {
            if (state is CheckInLoading) {
              return const AppShimmerCard(height: 160);
            }

            if (state is CheckInError) {
              return AppCard(
                child: Text(state.message, style: AppTextStyle.bodyMd),
              );
            }

            final availability = state is CheckInSuccess
                ? state.availability
                : null;
            final isLocked = availability?.isLocked ?? true;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Home placeholder', style: AppTextStyle.headlineMd),
                const SizedBox(height: AppSpacing.gutterMd),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isLocked
                            ? 'Weekly check-in is locked'
                            : 'Weekly check-in is open',
                        style: AppTextStyle.labelLg,
                      ),
                      const SizedBox(height: AppSpacing.gutterXs),
                      Text(
                        availability == null
                            ? 'Checking weekly window...'
                            : 'Next open date: '
                                  '${availability.nextOpenDate.toLocal().toString().split(' ').first}',
                        style: AppTextStyle.bodyMd,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterLg),
                AppButton(
                  label: isLocked
                      ? 'Check-in locked'
                      : "Start this week's check-in",
                  onPressed: isLocked
                      ? null
                      : () => context.goNamed(AppRoutes.weeklyCheckInName),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

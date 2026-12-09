import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/error_copy.dart';
import '../../../../core/router/routes.dart';
import '../../../history/presentation/cubit/history_cubit.dart';
import '../../../profile/presentation/cubit/profile_cubit.dart';
import '../widgets/error_state_widget.dart';

/// Connects [ErrorCopy] and navigation/retry actions to [ErrorStateWidget].
class ErrorContentSection extends StatelessWidget {
  const ErrorContentSection({
    super.key,
    required this.errorType,
    required this.source,
  });

  final AppErrorType errorType;
  final AppErrorSource source;

  void _handleTryAgain(BuildContext context) {
    switch (source) {
      case AppErrorSource.prediction:
        context.goNamed(AppRoutes.weeklyCheckInName);
      case AppErrorSource.history:
        context.read<HistoryCubit>().loadHistory();
        context.goNamed(AppRoutes.historyName);
      case AppErrorSource.profile:
        context.read<ProfileCubit>().loadProfile();
        context.goNamed(AppRoutes.profileName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ErrorStateWidget(
      icon: ErrorCopy.iconForType(errorType),
      title: ErrorCopy.titleFor(type: errorType, source: source),
      message: ErrorCopy.messageFor(type: errorType, source: source),
      tryAgainLabel: ErrorCopy.tryAgainLabel,
      onTryAgain: () => _handleTryAgain(context),
      backToHomeLabel: ErrorCopy.backToHomeLabel,
      onBackToHome: () => context.goNamed(AppRoutes.homeName),
    );
  }
}

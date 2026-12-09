import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../domain/constants/prediction_copy.dart';
import '../../domain/entities/prediction_entity.dart';
import '../sections/result_content_section.dart';

/// Screen displaying the user's burn rate estimate, SHAP factor contributions,
/// submitted check-in summary, disclaimer, and navigation actions.
class ResultView extends StatelessWidget {
  const ResultView({
    super.key,
    this.prediction,
  });

  final PredictionEntity? prediction;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          context.goNamed(AppRoutes.homeName);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.surface,
        appBar: AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(
              Icons.chevron_left_rounded,
              color: AppColors.primary,
            ),
            onPressed: () => context.goNamed(AppRoutes.homeName),
          ),
          title: Text(
            PredictionCopy.screenTitle,
            style: AppTextStyle.labelLg,
          ),
        ),
        body: SafeArea(
          child: ResultContentSection(prediction: prediction),
        ),
      ),
    );
  }
}

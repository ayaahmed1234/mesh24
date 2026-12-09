# Progress — Step 2: Auth Screens

- [x] **AppConfig & Splash State**: Added `AppConfig.appName = 'mesh 24/7'`, updated `main.dart` & `APP_SPEC.md`, and added `resolveSplash()` / `markOnboardingSeen()` in `AuthCubit` (`lib/core/config/app_config.dart`, `lib/features/auth/presentation/cubit/auth_cubit.dart`, `auth_state.dart`).
- [x] **Splash Screen**: Built `BrandLogoBadge`, `SplashDecorations`, `SplashContentSection`, and `SplashView` (`lib/features/auth/presentation/widgets/brand_logo_badge.dart`, `splash_decorations.dart`, `sections/splash_content_section.dart`, `view/splash_view.dart`).
- [x] **Onboarding Screen**: Built `OnboardingGraphic`, `OnboardingPageDots`, `OnboardingContentSection`, and `OnboardingView` (`lib/features/auth/presentation/widgets/onboarding_graphic.dart`, `onboarding_page_dots.dart`, `sections/onboarding_content_section.dart`, `view/onboarding_view.dart`).
- [x] **Validators & Sign in Screen**: Built `AppValidators`, `AuthHeaderDecoration`, `SignInFormSection`, and `SignInView` (`lib/core/utils/app_validators.dart`, `lib/features/auth/presentation/widgets/auth_header_decoration.dart`, `sections/sign_in_form_section.dart`, `view/sign_in_view.dart`).
- [x] **Create account Screen**: Built `TermsAgreementRow`, `CreateAccountFormSection`, and `CreateAccountView` (`lib/features/auth/presentation/widgets/terms_agreement_row.dart`, `sections/create_account_form_section.dart`, `view/create_account_view.dart`).
- [x] **Forgot password Screen**: Built `ForgotPasswordFormSection` and `ForgotPasswordView` (`lib/features/auth/presentation/sections/forgot_password_form_section.dart`, `view/forgot_password_view.dart`).
- [ ] **Final Verification**: Run `flutter analyze` and confirm all auth flows.

# Progress — Step 3: Core Flow (Work Profile, Home, Weekly Check-in, Calculating)

- [x] **Config & Validators**: Added `workHoursMin`/`workHoursMax` and default input constants in `AppConfig` (`lib/core/config/app_config.dart`), and added `jobLevel`/`workHours` validators in `AppValidators` (`lib/core/utils/app_validators.dart`).
- [x] **Work Profile Screen**: Built `PillToggleSelector`, `WorkHoursStepper`, `WfhSetupCard`, `WorkProfileFormSection`, and `WorkProfileView` (`lib/features/profile/presentation/widgets/`, `sections/work_profile_form_section.dart`, `view/work_profile_view.dart`).
- [x] **Mock Demo User**: Seeded in-memory demo user in `AuthMockData` (`sara@company.com` / `Password123`, `hasCompletedWorkProfile: true`, with default profile and 1 previous prediction `0.68`). New accounts created via Create account start with no work profile and no predictions.
- [x] **Home Screen**: Built `DateFormatter`, `HomeHeader`, `BurnRateSummaryCard`, `FirstCheckInPromptCard`, `HomeStatCard`, `HomeCheckInCard`, `HomeDashboardSection`, and `HomeView` (`lib/core/utils/date_formatter.dart`, `lib/features/check_in/presentation/widgets/`, `sections/home_dashboard_section.dart`, `view/home_view.dart`).
- [x] **Weekly Check-in Screen & Rolling 7-Day Availability**:
  - Replaced weekday window (`checkInOpenWeekdays`) with rolling 7-day interval (`AppConfig.checkInIntervalDays = 7`) from `lastSubmittedAt` in `GetCheckInAvailabilityUseCase` and `CheckInAvailabilityEntity` (`isOpen`, `nextOpenDate`, `hasSubmittedRecently`).
  - Added temporary debug override `AppConfig.debugForceCheckInState` (`DebugCheckInState`: `open`, `locked`, `alreadySubmitted`; default `null`).
  - Updated `DateFormatter` (`monthDay`) to remove weekday names/numbers, and updated `HomeDashboardSection`, `FirstCheckInPromptCard`, and `HomeCheckInCard` so new accounts never see a "Next check-in" date before their first submission.
  - Updated `CheckInMockData` & `CheckInMockDataSource` (`demo` user `lastSubmittedAt` = 3 days ago; new accounts have no `lastSubmittedAt`).
  - Built `CheckInInfoNote`, `CheckInStatusState`, `WeeklyCheckInSection`, and `WeeklyCheckInView` (`lib/features/check_in/presentation/widgets/`, `sections/weekly_check_in_section.dart`, `view/weekly_check_in_view.dart`).
  - Fixed `AppNumberChips` (`lib/core/widgets/app_number_chips.dart`) to render aligned equal-column rows using `AppConfig.numberChipsPerRow = 5` (2 rows of 5 for 1–10).
  - Made `chipsPerRow` optional (default `null`) in `AppNumberChips` and renamed `AppConfig.resourceAllocationChipsPerRow = 5` so Work Profile Job level stays single-row while Weekly Check-in Resource Allocation uses 2 aligned rows of 5.
- [x] **Calculating Screen**: Built `CalculatingProgressRing`, `CalculatingStepItem`, `CalculatingStatusSection`, and `CalculatingView`; wired check-in submission values + work profile into `PredictionCubit`, added `AppConfig.calculatingStepDuration`, blocked back navigation while calculating, added lifecycle-safe animation/prediction completion navigation to Result (`pushReplacementNamed`) and Error (`Try again` returns to Weekly check-in).
  - Created: `lib/features/prediction/presentation/widgets/calculating_progress_ring.dart`, `lib/features/prediction/presentation/widgets/calculating_step_item.dart`, `lib/features/prediction/presentation/sections/calculating_status_section.dart`
  - Changed: `lib/core/config/app_config.dart`, `lib/core/router/routes.dart`, `lib/features/check_in/presentation/sections/weekly_check_in_section.dart`, `lib/features/prediction/data/datasources/prediction_remote_datasource.dart`, `lib/features/prediction/data/datasources/prediction_mock_datasource.dart`, `lib/features/prediction/data/datasources/prediction_real_datasource.dart`, `lib/features/prediction/data/repositories/prediction_repository_impl.dart`, `lib/features/prediction/domain/repositories/prediction_repository.dart`, `lib/features/prediction/domain/usecases/prediction_usecases.dart`, `lib/features/prediction/presentation/cubit/prediction_cubit.dart`, `lib/features/prediction/presentation/view/calculating_view.dart`, `lib/features/prediction/presentation/view/error_view.dart`

# Progress — Step 6: Result Screen

- [x] **Result Screen**: Built `ResultScoreHeader`, `ShapFactorRow`, `CheckInInputsSummary`, `PredictionDisclaimerCard`, `ResultContentSection`, and `ResultView` following `screens/result and explaination.png` and `steady_design_system.md` (omitting Gender per design system guardrails).
  - Centralized all level messages, non-causal SHAP wording ("contributes to", "pushes up", "pulls down"), and disclaimer copy in `PredictionCopy`.
  - Extended `PredictionEntity` / `PredictionModel` with optional `mentalFatigue` and `resourceAllocation` so submitted inputs appear both when navigating from Calculating and when opening the latest saved prediction from Home ("View result").
  - Updated `PredictionMockDataSource.calculatePrediction` to compute dynamic SHAP contributions consistent with the inputs (top factors: Mental Fatigue and Resource Allocation), compute `deltaFromLastWeek` against the previous prediction (or `null` when none exists), and persist the latest prediction in memory so Home updates automatically.
  - Configured `PopScope` and the app bar back button to always return to Home, with shimmer only during real loading and safe empty/error states when data is missing.
  - Created: `lib/features/prediction/domain/constants/prediction_copy.dart`, `lib/features/prediction/presentation/widgets/result_score_header.dart`, `lib/features/prediction/presentation/widgets/shap_factor_row.dart`, `lib/features/prediction/presentation/widgets/check_in_inputs_summary.dart`, `lib/features/prediction/presentation/widgets/prediction_disclaimer_card.dart`, `lib/features/prediction/presentation/sections/result_content_section.dart`
  - Changed: `lib/core/router/routes.dart`, `lib/core/utils/date_formatter.dart`, `lib/features/prediction/domain/entities/prediction_entity.dart`, `lib/features/prediction/data/models/prediction_model.dart`, `lib/features/prediction/data/mock/prediction_mock_data.dart`, `lib/features/prediction/data/datasources/prediction_mock_datasource.dart`, `lib/features/prediction/presentation/sections/calculating_status_section.dart`, `lib/features/prediction/presentation/view/result_view.dart`

# Progress — Step 7: History Screen (with Empty State)

- [x] **History Screen & Empty State**: Built `HistoryHeader`, `HistoryTrendChart`, `HistoryListItem`, `HistoryShimmer`, `HistoryContentSection`, and updated `HistoryView` and `HistoryEmptyView` following `screens/history.png`, `screens/empty state.png`, and `steady_design_system.md`.
  - Added `DateFormatter.historyDate` (sentence-case `'Today'`, `'Yesterday'`, or `monthDay`, with no hardcoded weekday names).
  - Synced in-memory predictions between `PredictionMockData`, `PredictionMockDataSource`, and `HistoryMockDataSource` so the seeded demo user starts with its 1 previous prediction (`0.68`), new accounts start empty, and newly calculated predictions appear at the top of History immediately.
  - Extended `HistoryItemEntity` / `HistoryItemModel` with an optional `PredictionEntity? prediction` and `HistoryItemModel.fromPrediction` so tapping any history row opens `ResultView` for that exact prediction, with back navigation returning to History (`returnToPrevious` via `from=history` query parameter).
  - Handled shimmer loading, empty state (`Start check-in` button navigating to Weekly check-in without mentioning weekdays or next check-in dates), error retry state, and missing-field fallbacks safely.
  - Created: `lib/features/history/presentation/widgets/history_header.dart`, `lib/features/history/presentation/widgets/history_trend_chart.dart`, `lib/features/history/presentation/widgets/history_list_item.dart`, `lib/features/history/presentation/widgets/history_shimmer.dart`, `lib/features/history/presentation/sections/history_content_section.dart`
  - Changed: `lib/core/utils/date_formatter.dart`, `lib/core/router/routes.dart`, `lib/features/prediction/data/mock/prediction_mock_data.dart`, `lib/features/prediction/data/datasources/prediction_mock_datasource.dart`, `lib/features/prediction/presentation/view/result_view.dart`, `lib/features/history/domain/entities/history_item_entity.dart`, `lib/features/history/data/models/history_item_model.dart`, `lib/features/history/data/datasources/history_mock_datasource.dart`, `lib/features/history/presentation/view/history_view.dart`, `lib/features/history/presentation/view/history_empty_view.dart`

## Open items
- Remove `AppConfig.debugForceCheckInState` (`REMOVE BEFORE DELIVERY`) in `lib/core/config/app_config.dart` before production release.

## Next
- Weekly reminder notification when the check-in opens (needs local notifications or backend).

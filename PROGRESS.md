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

# Progress — Step 8: Profile Screen

- [x] **Profile Screen**: Built `ProfileHeader`, `WorkProfileSummaryCard`, `WorkProfileEditor`, `ProfilePrivacyCard`, `ProfileShimmer`, `ProfileContentSection`, and updated `ProfileView` following `screens/profile.png` and `steady_design_system.md` (omitting `Download my data` / `Delete my data` per Step 8 scope).
  - Centralized all Profile screen copy (including the future-estimates note, privacy note, confirmation toast, and sign-out dialog copy) in `ProfileCopy`.
  - Reused existing work profile widgets (`PillToggleSelector`, `AppNumberChips`, `WorkHoursStepper`, `WfhSetupCard`) for editing, validated with `AppValidators` and `AppConfig` bounds, and kept Save disabled until changes are made and valid.
  - Added sign-out confirmation dialog clearing the in-memory session via `AuthCubit.signOut()`, resetting `ProfileCubit`, and navigating to Sign in.
  - Created: `lib/features/profile/domain/constants/profile_copy.dart`, `lib/features/profile/presentation/widgets/profile_header.dart`, `lib/features/profile/presentation/widgets/work_profile_summary_card.dart`, `lib/features/profile/presentation/widgets/work_profile_editor.dart`, `lib/features/profile/presentation/widgets/profile_privacy_card.dart`, `lib/features/profile/presentation/widgets/profile_shimmer.dart`, `lib/features/profile/presentation/sections/profile_content_section.dart`
  - Changed: `lib/features/profile/presentation/cubit/profile_cubit.dart`, `lib/features/profile/presentation/view/profile_view.dart`
- [x] **Home Avatar -> Profile Tab**: Made the avatar in `HomeHeader` tappable via `onAvatarTap` in `HomeDashboardSection` to switch to the `AppRoutes.profileName` bottom-nav tab (`lib/features/check_in/presentation/widgets/home_header.dart`, `lib/features/check_in/presentation/sections/home_dashboard_section.dart`).

# Progress — Step 9: Error Screen & Error Handling

- [x] **Error Screen (`ErrorView`)**: Completed `ErrorView` (`View -> Section -> Widget`) with `ErrorContentSection` and `ErrorStateWidget` matching `screens/error state.png` and `steady_design_system.md`.
  - Centralized all user-facing error copy in `ErrorCopy` (`lib/core/error/error_copy.dart`) with `AppErrorType` (`connection`, `generic`, defaulting to `generic`) and `AppErrorSource` (`prediction`, `history`, `profile`), ensuring raw exception messages and stack traces are never displayed.
  - Wired `"Try again"` to return to Weekly check-in for failed predictions and reload the originating screen for History/Profile, `"Back to home"` to navigate to Home, and `PopScope` + AppBar back button so back navigation never leaves the user on a broken screen.
  - Hardened failure paths in Calculating, Result, History, Profile load, and Profile save so every failure shows `ErrorView` or a safe inline error state with retry (no white screens).
  - Added temporary `AppConfig.debugForcePredictionError` (`bool`, default `false`, `REMOVE BEFORE DELIVERY`) so `PredictionMockDataSource.calculatePrediction` throws `NetworkFailure` when enabled.
  - Created: `lib/core/error/error_copy.dart`, `lib/features/prediction/presentation/widgets/error_state_widget.dart`, `lib/features/prediction/presentation/sections/error_content_section.dart`
  - Changed: `lib/core/config/app_config.dart`, `lib/core/router/routes.dart`, `lib/features/prediction/data/datasources/prediction_mock_datasource.dart`, `lib/features/prediction/presentation/cubit/prediction_state.dart`, `lib/features/prediction/presentation/cubit/prediction_cubit.dart`, `lib/features/prediction/presentation/sections/calculating_status_section.dart`, `lib/features/prediction/presentation/sections/result_content_section.dart`, `lib/features/prediction/presentation/view/error_view.dart`, `lib/features/history/presentation/cubit/history_state.dart`, `lib/features/history/presentation/cubit/history_cubit.dart`, `lib/features/history/presentation/sections/history_content_section.dart`, `lib/features/profile/domain/constants/profile_copy.dart`, `lib/features/profile/presentation/cubit/profile_state.dart`, `lib/features/profile/presentation/cubit/profile_cubit.dart`, `lib/features/profile/presentation/sections/profile_content_section.dart`, `lib/features/profile/presentation/sections/work_profile_form_section.dart`

- [x] **Bug Fix — Failed Prediction Must Not Lock Check-in**:
  - Updated `CheckInMockData` & `CheckInMockDataSource` so `submitCheckIn` no longer persists `lastSubmittedAt` before prediction succeeds; `PredictionMockDataSource.calculatePrediction` now records both the prediction and `lastSubmittedAt` together only on success, and `CalculatingStatusSection` refreshes `CheckInCubit.loadAvailability()` when `PredictionSuccess` is emitted.
  - Updated `GetCheckInAvailabilityUseCase` (wired via `injection_container.dart`) with a defensive rule: if the user has no saved prediction, `isOpen` is always `true` even if `lastSubmittedAt` exists.
  - Updated `HomeDashboardSection` so `HomeCheckInCard` is only shown when a saved prediction exists; when `prediction == null`, Home shows `FirstCheckInPromptCard`.
  - **Real datasource / backend contract**: Submitting a check-in and creating the prediction must be one atomic operation on the backend (or the backend must roll back the check-in `lastSubmittedAt` if prediction creation fails) so a failed prediction never locks the user out of their weekly check-in.
  - Changed: `lib/features/check_in/data/mock/check_in_mock_data.dart`, `lib/features/check_in/data/datasources/check_in_mock_datasource.dart`, `lib/features/prediction/data/datasources/prediction_mock_datasource.dart`, `lib/features/check_in/domain/usecases/get_check_in_availability_usecase.dart`, `lib/core/di/injection_container.dart`, `lib/features/prediction/presentation/sections/calculating_status_section.dart`, `lib/features/check_in/presentation/sections/home_dashboard_section.dart`

- [x] **Bug Fix — Home Dashboard State After Failed Prediction**: Scoped a dedicated `PredictionCubit` to `HomeView` and added route-return refresh in `HomeDashboardSection` so calculation failures never put Home into an error state (`lib/features/check_in/presentation/view/home_view.dart`, `lib/features/check_in/presentation/sections/home_dashboard_section.dart`).

## Open items
- Confirm ranges (Job level, Mental Fatigue, Resource Allocation) in `AppConfig`.
- Confirm Low/Moderate/High burn rate thresholds (`burnRateLowThreshold`, `burnRateHighThreshold`) in `AppConfig`.
- Finalize API contract with the backend teammate (including atomic check-in submit + prediction).
- Retrain model with Gender.
- Weekly reminder notification when the check-in opens (local notifications or backend).

# Progress — Step 11: App Identity

- [x] **Native App Identity Updated**:
  - **Identifier**: `com.mesh247.app` (`com.mesh247.app.RunnerTests` for iOS `RunnerTests`)
  - **Display name**: `mesh 24/7`
  - **Dart package name note**: The Dart `name:` in `pubspec.yaml` (`mesh24`) was intentionally NOT changed so existing `package:` imports remain intact; Dart code continues to use `AppConfig.appName`.
  - **Files changed**:
    - Android: `android/app/build.gradle.kts` (`namespace`, `applicationId`), `android/app/src/main/AndroidManifest.xml` (`android:label`), moved `MainActivity.kt` to `android/app/src/main/kotlin/com/mesh247/app/MainActivity.kt` and removed old `com/example/mesh24` folder.
    - iOS: `ios/Runner.xcodeproj/project.pbxproj` (`PRODUCT_BUNDLE_IDENTIFIER`), `ios/Runner/Info.plist` (`CFBundleDisplayName`, `CFBundleName`).
    - Web / Desktop display titles: `web/index.html`, `web/manifest.json`, `windows/runner/main.cpp`, `windows/runner/Runner.rc`, `linux/runner/my_application.cc`.

# Progress — Step 10: Cleanup Before Delivery

- [x] **All Screens Complete**: All 14 screens (Splash, Onboarding, Sign in, Create account, Forgot password, Work profile, Home, Weekly check-in, Calculating, Result and explanation, History, History empty, Profile, Error) are implemented and wired.
- [x] **Removed Temporary Debug Flags**:
  - Removed `DebugCheckInState`, `AppConfig.debugForceCheckInState`, and `AppConfig.debugForcePredictionError` from `lib/core/config/app_config.dart`.
  - Removed forced-state branch in `GetCheckInAvailabilityUseCase` (`lib/features/check_in/domain/usecases/get_check_in_availability_usecase.dart`), keeping the real rolling 7-day logic, first check-in always open, and failed-prediction-does-not-count-as-check-in rules intact.
  - Removed `debugForcePredictionError` check and unused `failures.dart` import from `PredictionMockDataSource` (`lib/features/prediction/data/datasources/prediction_mock_datasource.dart`).
  - Updated comments in `CheckInStatusState` and `HomeCheckInCard`.
  - **Unused UI state note**: The `"locked"` UI state in `CheckInStatusState` (`lib/features/check_in/presentation/widgets/check_in_status_state.dart`) and `HomeCheckInCard` (`lib/features/check_in/presentation/widgets/home_check_in_card.dart`) is kept intact so nothing breaks, and is currently unused by the real availability logic.
- [x] **Hardcoded Values Audit**:
  - Replaced hardcoded `7 days` in `CheckInStatusState` with `${AppConfig.checkInIntervalDays}`.
  - Verified no hardcoded weekday names exist in `lib/` and `"mesh 24/7"` appears only in `AppConfig.appName`.
  - Remaining non-trivial/intentional constants left in place: `AppValidators.minPasswordLength` (`8`) and full-name minimum length (`2`) in `lib/core/utils/app_validators.dart`, plus mock formula weights and seed offsets in `lib/features/*/data/mock/` and `PredictionMockDataSource`.
- [x] **Updated `APP_SPEC.md`**: Updated navigation (4 tabs), rolling 7-day check-in rule (removing Thursday–Saturday / weekday windows), check-in states (noting unused `locked` state), atomic submit + prediction requirement, planned weekly reminder notification, and Error screen cases.

# Progress — Step 12a: Branding Assets Generator

- [x] **Created Branding Generator**: Added `tool/generate_branding_test.dart` to render the existing Splash logo mark (`BrandLogoBadge`: `AppColors.accent` rounded square with `AppColors.primary` gauge arc and needle) via `CustomPainter` / `Canvas` at high resolution without text or `google_fonts`:
  - `assets/branding/app_icon.png` (`1024x1024`, opaque `AppColors.primary` background, mark sized at `55%` inside the central `66%` Android adaptive-icon safe zone).
  - `assets/branding/splash_logo.png` (`512x512`, transparent background, mark only).
- [ ] **Run Generator**: Run the following command to generate the PNG files:
  ```
  flutter test tool/generate_branding_test.dart
  ```
- **Note**: You can replace `assets/branding/app_icon.png` (and/or `assets/branding/splash_logo.png`) later with a custom-designed logo and rerun the icon/splash generation commands from Step 12.

# Progress — Step 12: App Icon & Native Splash (Blocked)

- [ ] **Blocked — Missing `assets/branding/app_icon.png`**: Checked `assets/branding/` before modifying `pubspec.yaml`, and `assets/branding/app_icon.png` (and `assets/branding/splash_logo.png`) does not exist yet. Stopped without creating any images or editing `pubspec.yaml`.
  - Run `flutter test tool/generate_branding_test.dart` (from Step 12a) or place your `1024x1024` `assets/branding/app_icon.png` file in place, then re-run Step 12.

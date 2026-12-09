# Progress — Step 2: Auth Screens

- [x] **AppConfig & Splash State**: Added `AppConfig.appName = 'mesh 24/7'`, updated `main.dart` & `APP_SPEC.md`, and added `resolveSplash()` / `markOnboardingSeen()` in `AuthCubit` (`lib/core/config/app_config.dart`, `lib/features/auth/presentation/cubit/auth_cubit.dart`, `auth_state.dart`).
- [x] **Splash Screen**: Built `BrandLogoBadge`, `SplashDecorations`, `SplashContentSection`, and `SplashView` (`lib/features/auth/presentation/widgets/brand_logo_badge.dart`, `splash_decorations.dart`, `sections/splash_content_section.dart`, `view/splash_view.dart`).
- [x] **Onboarding Screen**: Built `OnboardingGraphic`, `OnboardingPageDots`, `OnboardingContentSection`, and `OnboardingView` (`lib/features/auth/presentation/widgets/onboarding_graphic.dart`, `onboarding_page_dots.dart`, `sections/onboarding_content_section.dart`, `view/onboarding_view.dart`).
- [x] **Validators & Sign in Screen**: Built `AppValidators`, `AuthHeaderDecoration`, `SignInFormSection`, and `SignInView` (`lib/core/utils/app_validators.dart`, `lib/features/auth/presentation/widgets/auth_header_decoration.dart`, `sections/sign_in_form_section.dart`, `view/sign_in_view.dart`).
- [ ] **Create account Screen**: `TermsAgreementRow`, `CreateAccountFormSection`, `CreateAccountView` + wiring.
- [ ] **Forgot password Screen**: `ForgotPasswordFormSection`, `ForgotPasswordView` + wiring.
- [ ] **Final Verification**: Run `flutter analyze` and confirm all auth flows.

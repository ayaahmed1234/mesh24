# Progress — Step 2: Auth Screens

- [x] **AppConfig & Splash State**: Added `AppConfig.appName = 'mesh 24/7'`, updated `main.dart` & `APP_SPEC.md`, and added `resolveSplash()` / `markOnboardingSeen()` in `AuthCubit` (`lib/core/config/app_config.dart`, `lib/features/auth/presentation/cubit/auth_cubit.dart`, `auth_state.dart`).
- [x] **Splash Screen**: Built `BrandLogoBadge`, `SplashDecorations`, `SplashContentSection`, and `SplashView` (`lib/features/auth/presentation/widgets/brand_logo_badge.dart`, `splash_decorations.dart`, `sections/splash_content_section.dart`, `view/splash_view.dart`).
- [ ] **Onboarding Screen**: `OnboardingGaugeGraphic`, `OnboardingPageDots`, `OnboardingContentSection`, `OnboardingView` + wiring.
- [ ] **Validators & Sign in Screen**: `AppValidators`, `AuthHeaderDecoration`, `SignInFormSection`, `SignInView` + wiring.
- [ ] **Create account Screen**: `TermsAgreementRow`, `CreateAccountFormSection`, `CreateAccountView` + wiring.
- [ ] **Forgot password Screen**: `ForgotPasswordFormSection`, `ForgotPasswordView` + wiring.
- [ ] **Final Verification**: Run `flutter analyze` and confirm all auth flows.

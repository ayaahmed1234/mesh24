# mesh 24/7: App Spec

Mobile app for the employee (not HR). Predicts Burn Rate (0 to 1) and explains it with SHAP.
Language: English only.

## Screens (14)
Splash, Onboarding, Sign in, Create account, Forgot password, Work profile, Home, Weekly check-in, Calculating, Result and explanation, History, History (empty), Profile, Error.
Plus a "check-in locked" state on Home/Check-in.

## Flow
Splash -> Onboarding -> Sign in / Create account -> Work profile (once) -> Home -> Weekly check-in -> Calculating -> Result -> History.

## Inputs (7)
Profile (filled once, editable later): Gender (Female / Male), Company type (Service / Product), Job level (0 to 5), Work hours, WFH setup (Yes / No).
Weekly check-in: Mental Fatigue score (0 to 10), Resource Allocation (1 to 10).

## Output
Burn Rate between 0 and 1.
Levels: Low / Moderate / High (thresholds 0.35 and 0.6, temporary).
Result screen shows top factors from SHAP. Wording must say "contribution to the prediction", never "cause".

## Check-in window
Check-in is weekly and open Thursday to Saturday (assumption, not confirmed). Outside the window the check-in is locked.

## Data
Mock data for now. A teammate will build the real APIs later, so mock repositories must be swappable with real ones by changing one provider.
# mesh 24/7: App Spec

Mobile app for the employee (not HR). Predicts Burn Rate (0 to 1) and explains it with SHAP.
Language: English only.

## Screens (14)
Splash, Onboarding, Sign in, Create account, Forgot password, Work profile, Home, Weekly check-in, Calculating, Result and explanation, History, History (empty), Profile, Error.

## Navigation
- Bottom navigation bar has 4 tabs: Home, Check-in, History, Profile.

## Flow
Splash -> Onboarding -> Sign in / Create account -> Work profile (once) -> Home -> Weekly check-in -> Calculating -> Result -> History.

## Inputs (7)
Profile (filled once, editable later): Gender (Female / Male), Company type (Service / Product), Job level (0 to 5), Work hours, WFH setup (Yes / No).
Weekly check-in: Mental Fatigue score (0 to 10), Resource Allocation (1 to 10).

## Output
Burn Rate between 0 and 1.
Levels: Low / Moderate / High (thresholds 0.35 and 0.60, temporary).
Result screen shows top factors from SHAP. Wording must say "contribution to the prediction", never "cause".

## Check-in rule & states
- There is NO fixed weekday window.
- First check-in is open immediately. After submitting, the next check-in opens 7 days after the last submission (`AppConfig.checkInIntervalDays`) and stays open until submitted.
- Check-in tab states:
  - **Open**: shows the weekly check-in form.
  - **Already submitted**: shows the next open date and a button to view the latest result.
  - Note: a "locked" UI state exists in the codebase (`CheckInStatusState` / `HomeCheckInCard`) but is currently unused by the real availability logic.
- A check-in counts as submitted only if the prediction succeeded and was saved (submit + prediction must be one atomic operation on the backend, or rolled back on failure).
- Weekly reminder notification when the check-in opens is planned (not built yet).

## Error screen & error handling
- Two user-facing error types (`AppErrorType`):
  - **Connection** (`NetworkFailure`, `TimeoutFailure`): prompts the user to check their connection and try again.
  - **Generic** (all other failures): shows a calm generic error message without raw exceptions or stack traces.
- Where errors appear:
  - **Calculating -> Error screen**: failed predictions navigate to `ErrorView` with `"Try again"` (returns to Weekly check-in) and `"Back to home"`.
  - **History / Profile load**: failures can show `ErrorView` or inline retry states; `"Try again"` reloads the originating screen.
  - **Result / Profile save**: safe inline error or toast feedback without leaving the user on a broken screen.

## Data
Mock data for now. A teammate will build the real APIs later, so mock repositories must be swappable with real ones by changing one provider (`AppConfig.useMockData`).

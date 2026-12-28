# MotoLog — Agent Rules (Flutter)

MotoLog's mobile app is Flutter, located in `flutter_app/`. The Next.js code at the repo root is the legacy web/API backend; do not run its npm checks for Flutter work.

## CRITICAL PROTOCOL: PRE-PUSH QUALITY GATE

Every Flutter task MUST conclude with local verification (run inside `flutter_app/`):

1. **Analyzer:** `flutter analyze` — 0 issues.
2. **Tests:** `flutter test` — all pass.
3. **Build (when shipping):** `flutter build ios --release` — succeeds.
4. **Secrets Guard:** never commit `.env*` or service keys (`.gitignore`).

Then, when asked to ship or when finishing a task:

1. `git status`
2. `git add .`
3. `git commit -m "feat/fix: <description>"`
4. `git push https://github.com/alfiannuha/motolog.git HEAD`

Target remote: `https://github.com/alfiannuha/motolog.git` (branch `main` or active working branch).

## Flutter Rules

- Preserve existing business logic, API contracts (`api.call` → `/api/mobile`), models and `setState` architecture.
- Use the design system in `flutter_app/lib/ui.dart` and reusable widgets in `lib/components.dart`.
- Respect `context.motionDisabled` (iOS Reduce Motion) for all animations.
- Never invent business data; unavailable data must be shown as unavailable.

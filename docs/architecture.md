# The Great Flutter Template Architecture

This document captures the reusable implementation architecture for new Flutter products started from this template.

## 1. System Shape

The template is split into three potential surfaces:

- `mobile/`: Flutter app generated with `very_good_cli`, using the Very Good Core template, Material 3, flavors, `bloc`, `go_router`, localization, widget tests, and debug-only Marionette instrumentation.
- `site/`: optional Jaspr web surface for HTML-first pages, SSR/static generation, SEO, waitlists, docs, and public previews.
- `backend/`: optional Rust backend using Axum, Tokio, SQLx, Redis, tracing, provider adapters, Firebase JWT validation, quotas, and trusted server-side integrations.
- `firebase/`: optional Firebase Auth, Firestore, Storage, Crashlytics, Analytics, App Check, Remote Config, Secret Manager, emulator config, and security rules.

High-level rule:

- Flutter owns user experience and local UX caching.
- Jaspr owns SEO-friendly public web surfaces when Flutter Web is the wrong fit.
- Rust backend owns trust boundaries, sensitive provider calls, quotas, billing ledger, and normalized API contracts when the target app needs those capabilities.
- Firebase owns authentication, real-time app state, crash/analytics telemetry, and mobile infrastructure.

## 2. Mobile Architecture

Current baseline:

- `lib/app`: app composition, routing, theme.
- `lib/onboarding`: sample welcome and onboarding flow.
- `lib/discovery`: placeholder primary feature surface.
- `lib/matches`: placeholder secondary workflow surface.
- `lib/profile`: placeholder account/profile surface.

Target layering:

- `ui`: feature screens, widgets, navigation, design system.
- `domain`: app models and use cases.
- `data`: repositories, services, local cache, Firebase clients, backend clients.

Feature work should prefer this flow:

1. Define domain model.
2. Add service/repository contract.
3. Add cubit/bloc or view model.
4. Build UI.
5. Add widget/unit tests.
6. Run analyzer, tests, and runtime visual QA.

## 3. Optional Jaspr Web Architecture

Use Jaspr for:

- SEO-indexable landing pages.
- Waitlist and prelaunch pages.
- Public product pages.
- Blog, help center, safety center, and docs.
- Static or server-rendered documentation.
- Lightweight authenticated web flows that do not require mobile-app parity.

Prefer Flutter Web for:

- App-like experiences that should share most UI code with mobile.
- Internal debug/admin surfaces where SEO does not matter.
- Highly interactive app flows where Flutter widgets are the primary value.

Do not use Jaspr to bypass backend trust boundaries. Provider keys, AI keys, Firebase Admin credentials, and billing secrets never belong in Jaspr client code.

## 4. MCP-First Development Workflow

MCP is a first-class part of the development architecture.

Use:

- Dart/Flutter MCP for development-time project intelligence.
- Marionette MCP for runtime Flutter interaction and screenshot-based QA.
- Very Good CLI and GitHub Actions for reproducible non-agent validation.

### 4.1 Dart/Flutter MCP Responsibilities

Use Dart/Flutter MCP for:

- Dependency research before adding packages.
- Checking current Flutter/Dart project shape.
- Running or routing `flutter analyze`, `dart format`, and `flutter test`.
- Investigating package APIs and migration notes.
- Assisting implementation before runtime UI validation.

Do not use it as the only quality gate. Every meaningful change still needs terminal or CI validation.

### 4.2 Marionette MCP Responsibilities

Use Marionette MCP for runtime QA of the running Flutter app:

- Inspect the live Flutter widget tree.
- Tap, scroll, type, and navigate through app flows.
- Capture screenshots for visual review.
- Read app logs through the Flutter runtime channel.
- Validate that implemented UI actually renders and behaves as expected.

Marionette is debug/dev-only:

- `marionette_flutter` may be an app dependency.
- `marionette_mcp` may be a dev dependency or global developer tool.
- `MarionetteBinding` must initialize only in development/staging debug entrypoints.
- Production builds must not initialize Marionette.

### 4.3 Hybrid QA Flow

Every visual or interaction-heavy Flutter change should follow this sequence:

1. Build-time validation through Dart/Flutter tooling.
2. Local unit/widget coverage through `very_good test --coverage`.
3. Runtime launch of development flavor.
4. Marionette MCP connection to the running app.
5. Widget-tree inspection for route/screen state.
6. Interaction smoke test with taps, scrolls, and input.
7. Screenshot capture for visual review.
8. Final terminal validation.
9. Push and verify GitHub Actions.

Minimum runtime smoke suite:

- Welcome screen renders without overflow.
- Onboarding opens from welcome.
- Main feature surface opens from onboarding.
- Bottom navigation reaches secondary workflow.
- Bottom navigation reaches profile/account surface.
- Primary CTA is visible on the main content card.

## 5. Commands

Local validation from repo root:

```powershell
cd mobile
dart format lib test
flutter analyze
very_good test --coverage --min-coverage 98 --show-uncovered
very_good packages check licenses --dependency-type="direct-main,transitive" --allowed="MIT,BSD-3-Clause,BSD-2-Clause,Apache-2.0,Zlib" --skip-packages="pubspec_lock_parse"
```

Run app for Marionette/browser QA:

```powershell
cd mobile
flutter run -d web-server --web-hostname 127.0.0.1 --web-port 52024 -t lib/main_development.dart
```

Run Marionette MCP from the app directory:

```powershell
cd mobile
dart run marionette_mcp
```

Jaspr setup, if `site/` is added:

```powershell
dart pub global activate jaspr_cli
jaspr create site
cd site
jaspr serve
jaspr build
```

## 6. CI Architecture

Root-level GitHub workflows own repository validation:

- `.github/workflows/main.yaml`: mobile format, analyze, bloc lint, tests, coverage, spell check.
- `.github/workflows/license_check.yaml`: dependency license validation for `mobile/`.
- `.github/dependabot.yaml`: GitHub Actions and Pub dependency update scans.

The mobile app stays under `mobile/`, but workflows live at repo root because GitHub ignores nested `.github/workflows` directories.

If `site/` is added, CI should include a separate Jaspr job for `dart format`, `dart analyze`, `dart test`, and `jaspr build`.

## 7. Quality Gates

Minimum gate for a Flutter UI change:

- `flutter analyze` passes.
- `very_good test --coverage --min-coverage 98` passes.
- Relevant widget tests added or updated.
- Runtime smoke flow verified with Marionette or browser automation.
- At least one screenshot checked for each materially changed screen.

Minimum gate for architecture-sensitive changes:

- Architecture docs updated if toolchain, workflow, or trust boundary changes.
- `.env.example` updated if configuration changes.
- CI updated if validation expectations change.

## 8. References

- Dart and Flutter MCP server: https://docs.flutter.dev/ai/mcp-server
- `dart_mcp` package: https://pub.dev/packages/dart_mcp
- Marionette Flutter package: https://pub.dev/packages/marionette_flutter
- Marionette MCP package: https://pub.dev/packages/marionette_mcp
- Very Good CLI: https://pub.dev/packages/very_good_cli
- Jaspr: https://jaspr.site/
- Jaspr docs: https://docs.jaspr.site/

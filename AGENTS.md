# Repository Agent Instructions

You are working on `The Great Flutter Template`, a reusable Flutter foundation for production-minded apps.

## Product Principle

Keep this repository generic. It should provide app architecture, CI, testing, MCP workflows, environment conventions, and placeholder UI without embedding private product strategy.

## Non-Negotiables

- Do not add product-specific strategy unless the target app has already forked from this template.
- Do not call AI, payment, analytics, or other paid providers directly from Flutter unless the target app explicitly chooses that architecture.
- Do not hardcode API keys, provider tokens, model keys, Firebase secrets, or test credentials.
- Do not remove development/staging/production flavor structure unless explicitly requested.
- Do not initialize Marionette in production builds.

## Required Technology Direction

- Flutter app generated with `very_good_cli`.
- Use the Very Good Core app template as the baseline unless there is a strong technical reason not to.
- Keep the VGV flavor model: development, staging, production.
- Use `bloc`/`cubit` patterns unless the existing generated template later changes.
- Use project-local Flutter Agent Skills from `.agents/skills` when implementing Flutter architecture, routing, localization, widget tests, integration tests, JSON serialization, previews, or responsive layouts.
- Keep Marionette MCP support debug-only:
  - `marionette_flutter` as app dependency.
  - `marionette_mcp` as dev dependency or global developer tool.
  - initialize `MarionetteBinding` only in debug/dev entry points.
- Use Marionette for runtime UI inspection, smoke flows, screenshots, and AI-assisted interaction tests.

## Initial Scaffold Command

For new projects based on this template, prefer:

```powershell
very_good create flutter_app mobile --description "Production Flutter app template" --org-name "com.example" --application-id "com.example.app"
```

Then install mobile dependencies from inside `mobile/`:

```powershell
flutter pub add marionette_flutter
dart pub add dev:marionette_mcp
flutter pub get
```

## Verification Baseline

After app scaffold or meaningful Flutter changes:

```powershell
very_good test --coverage
flutter analyze
```

For UI work, also run the app in debug mode and verify with Marionette or browser/device screenshots.

## Documentation

Use `docs/architecture.md` as the primary engineering context. Keep it generic unless the repository has been forked for a specific product.

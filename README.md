# The Great Flutter Template

A production-minded Flutter starter built from a real app foundation: Very Good CLI, flavors, `go_router`, Material 3, strict CI, local agent skills, Marionette MCP runtime inspection, Patrol-ready E2E planning, Firebase-ready configuration, and optional Jaspr web architecture.

This repository is intentionally generic. It keeps the engineering foundation and removes product-specific strategy so it can be reused for new Flutter apps.

## What Is Included

- Flutter app generated with `very_good_cli`.
- Very Good Core template with development, staging, and production entrypoints.
- `go_router` app shell with welcome, onboarding, discovery, matches, and profile placeholder routes.
- Material 3 theme with light/dark mode.
- Debug-only Marionette integration in development and staging entrypoints.
- Project-local Flutter Agent Skills in `.agents/skills`.
- GitHub Actions for format, analyze, bloc lint, tests, coverage, spell check, and license checks.
- `.env.example` with safe placeholder values.
- Architecture notes for mobile, optional Jaspr web, Firebase, Rust backend boundaries, MCP QA, and CI.

## Repository Layout

```text
.
├── mobile/            # Flutter app
├── docs/              # Architecture and workflow docs
├── .agents/skills/    # Local Flutter agent skills
├── .github/           # CI, spell check, Dependabot
├── AGENTS.md          # Agent instructions
└── .env.example       # Environment variable template
```

## Local Setup

```powershell
cd mobile
flutter pub get
flutter analyze
very_good test --coverage --min-coverage 98 --show-uncovered
```

Run the development app for browser or Marionette inspection:

```powershell
cd mobile
flutter run -d web-server --web-hostname 127.0.0.1 --web-port 52024 -t lib/main_development.dart
```

Run Marionette MCP from the app directory:

```powershell
cd mobile
dart run marionette_mcp
```

## Template Usage

1. Create a new repository from this template.
2. Rename `mobile` package metadata, application IDs, and display names.
3. Replace placeholder screens with product-specific features.
4. Configure Firebase with `flutterfire configure` only after package IDs are final.
5. Keep provider secrets out of git and use `.env.example` as the public contract.

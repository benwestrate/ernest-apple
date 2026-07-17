# Repository Guidelines

## Project Structure & Module Organization

Ask Ernest is a Swift 6 multiplatform app generated from `project.yml` into `AskErnest.xcodeproj`. App entry points live in `Apps/AskErnestApp`. Feature workflows are under `Features/`, shared contracts and domain code under `Core/`, and provider integrations under `Integrations/`. Tests mirror these areas in `Tests/AppShellTests`, `Tests/CoreTests`, `Tests/OnboardingTests`, and `Tests/IntegrationTests`. Configuration plists are in `Config/`; local mail tooling is in `Scripts/MailHarness`.

## Build, Test, and Development Commands

- `xcodegen generate`: regenerate `AskErnest.xcodeproj` after changing `project.yml`.
- `xcodebuild build -project AskErnest.xcodeproj -scheme AskErnest -destination 'platform=iOS Simulator,name=iPhone 17'`: build the iOS app.
- `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'platform=iOS Simulator,name=iPhone 17'`: run iOS XCTest suites.
- `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnestMac -destination 'platform=macOS'`: run macOS XCTest suites.
- `python3 Scripts/MailHarness/mail_harness.py doctor`: verify Docker-backed IMAP harness prerequisites.
- `python3 Scripts/MailHarness/mail_harness.py reset && python3 Scripts/MailHarness/mail_harness.py seed --scenario imap-smoke`: start and seed GreenMail.

## Coding Style & Naming Conventions

Use standard Swift formatting: four-space indentation, one primary type per file when practical, and descriptive XCTest names such as `testFreeTierBlocksSecondIMAPConnectionBeforeConnectionAttempt`. Types use `UpperCamelCase`; methods, properties, and enum cases use `lowerCamelCase`. Keep architectural boundaries explicit: `Features/` and `Core/AIAgentRuntime/` should depend on domain contracts, not provider implementation types.

## Testing Guidelines

Tests use XCTest with conditional `@testable import AskErnest` / `AskErnestMac` imports for shared suites. Add focused tests beside related suites under `Tests/`. Keep integration tests gated when they need local services; `IMAPMailHarnessIntegrationTests` requires the mail harness and `ASK_ERNEST_IMAP_HARNESS=1`. Prefer deterministic fixtures and recording fakes over network access in unit tests.

## BMAD Work Tracking

Whenever any `bmad-*` skill reads or changes epics, stories, sprint state, reviews, deferred work, quick-dev specs, or retrospectives, also load and follow `.agents/skills/bmad-linear/SKILL.md` in full. Linear is authoritative for implementation tracking; never create or update `_bmad-output/implementation-artifacts`, `planning-artifacts/epics.md`, or `sprint-status.yaml`. PRDs, architecture, UX, research, readiness reports, and repository context remain Git-backed Markdown. If the BMAD workflow and the Linear contract disagree about implementation artifact storage, the Linear contract wins.

## Task Completion Requirements

Complete every task by launching the app through the Xcode Device hub, running through the affected workflow, and verifying that all acceptance criteria pass. Automated build and test results supplement, but do not replace, this hands-on verification.

## Commit & Pull Request Guidelines

Recent commits use concise imperative subjects, for example `Add IMAP mail harness` and `Enforce free-tier account limits in onboarding`. Keep commits scoped to one behavior or artifact update. PRs should describe the change, list tests run, link relevant stories or issues, and include screenshots or simulator notes for UI changes. Call out skipped gated tests.

## Security & Configuration Tips

Always use the 1Password MCP for any and all secrets, including OAuth client IDs, tokens, credentials, API keys, certificates, and local test passwords. Do not hard-code secrets, commit secret-bearing files, paste secret values into docs, or store them in ad hoc local files. OAuth IDs are injected through Xcode build settings from `project.yml`; retrieve real values through 1Password when needed.

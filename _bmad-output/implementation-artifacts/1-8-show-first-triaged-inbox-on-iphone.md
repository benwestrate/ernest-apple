# Story 1.8: Show the first triaged inbox on iPhone

Status: review

## Story

As a user,
I want a grouped triage dashboard on iPhone,
so that I can immediately see what matters.

## Acceptance Criteria

1. **Given** a user completes onboarding on iPhone
   **When** their first inbox view is shown
   **Then** the app displays the triage dashboard as the first screen
   **And** the dashboard follows the locked v1 grouped-summary UX direction.
2. **Given** the iPhone triage dashboard is shown
   **When** category rows are rendered
   **Then** each row includes category identity, count, and recent preview information
   **And** the highest-priority category is visually emphasized.
3. **Given** the v1 category model is part of the core product experience
   **When** the dashboard is displayed
   **Then** the top-level categories reflect the canonical v1 category structure
   **And** the grouped list supports quick-glance comprehension of what matters first.
4. **Given** the user is on iPhone
   **When** they view the dashboard
   **Then** the layout uses touch-first native navigation patterns
   **And** search and compose remain globally reachable from the primary navigation structure.
5. **Given** the dashboard has no available content yet or is still preparing content
   **When** the screen loads
   **Then** the app shows a calm empty or loading state consistent with the UX direction
   **And** the user is not shown a confusing or broken first-inbox experience.

## Tasks / Subtasks

- [x] Route completed iPhone onboarding to the triage dashboard (AC: 1, 4)
  - [x] Make the triage dashboard the first post-onboarding destination on iPhone.
  - [x] Preserve global access to Search and Compose.
- [x] Build first-use grouped category summary on iPhone (AC: 1, 2, 3)
  - [x] Render canonical v1 categories in the locked grouped-summary direction.
  - [x] Include category identity, count, and preview information.
  - [x] Visually emphasize the highest-priority category.
- [x] Implement first-use empty/loading states (AC: 5)
  - [x] Use calm loading or empty states while mail/category data is preparing.
  - [x] Avoid broken or ambiguous first-inbox presentation.
- [x] Add tests for iPhone first inbox (AC: 1, 2, 3, 4, 5)
  - [x] UI tests for post-onboarding routing.
  - [x] Feature tests for category ordering, row content, and priority emphasis.
  - [x] Accessibility checks for row labels and touch targets.

## Dev Notes

### Story Intent

This story creates the first useful iPhone inbox after onboarding. It overlaps intentionally with the later Epic 2 triage dashboard story, but Epic 1 owns the first-use handoff and minimum iPhone dashboard arrival experience.

### Relationship to Later Epic 2 Stories

Epic 2 deepens triage dashboard, category detail, email detail, correction, and priority-pass behavior. This story should provide the initial post-onboarding iPhone landing experience without absorbing the full Epic 2 implementation scope.

### Relevant Requirements

- FR5, FR10, FR15, FR17, and FR55 are advanced by showing a first grouped triaged inbox on iPhone. [Source: _bmad-output/planning-artifacts/epics.md#FR-Coverage-Map]
- UX requires the iPhone triage dashboard to be the first view users see and to follow the locked v1 grouped-summary direction. [Source: _bmad-output/planning-artifacts/epics.md#UX-Design-Requirements]
- The locked UX direction is canonical for dashboard and onboarding. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Locked-Visual-Direction]

### Architecture Compliance

- Put iPhone dashboard state and UI in the triage dashboard feature boundary. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Consume unified internal mail/category models rather than provider payloads. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Prefer skeleton states and inline progress for normal loading. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- Use Things-style grouped hierarchy rather than dashboard-heavy cards. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Chosen-Direction]
- Canonical top-level categories must follow the locked v1 category structure. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Chosen-Direction]
- Keep iPhone touch-first and support VoiceOver, large tap targets, and reduced motion. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Suggested File Targets

- `Features/TriageDashboard/`
- `Features/Onboarding/` completion routing
- `Core/SharedUI/GroupedCategorySummaryRow.swift`
- related iPhone UI tests

### Testing Requirements

- Add UI coverage for completing onboarding on iPhone and landing in triage dashboard.
- Add feature tests for category ordering and priority emphasis.
- Add accessibility checks for grouped category rows.

### Scope Boundaries / Anti-Drift

- Do not implement category drill-in, email detail, correction flows, or full priority-pass orchestration here.
- Do not change canonical category vocabulary away from UX/architecture truth.
- Do not require remote AI or live sync for the first loading/empty state.

### References

- `_bmad-output/planning-artifacts/epics.md#UX-Design-Requirements`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Locked-Visual-Direction`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Chosen-Direction`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/implementation-artifacts/2-1-triage-dashboard-and-category-summary.md`

## Dev Agent Record

### Agent Model Used

GPT-5

### Debug Log References

- Split from inline Epic 1 content in `_bmad-output/planning-artifacts/epics.md`.
- Baseline: iOS and macOS suites each passed 88 tests with the gated IMAP harness test skipped.
- Routing task: focused app-shell tests passed 14 tests; full iOS and macOS suites each passed 90 tests with the gated IMAP harness test skipped.
- Grouped-summary task: focused dashboard/architecture tests passed 5 tests; full iOS and macOS suites each passed 94 tests with the gated IMAP harness test skipped.
- Edge-state task: focused dashboard tests passed 8 tests; full iOS and macOS suites each passed 98 tests with the gated IMAP harness test skipped.
- Test-coverage task: focused UI tests passed 2 tests; final iOS suite passed 99 unit tests and 2 UI tests, and final macOS suite passed 99 tests. The gated IMAP harness test was skipped in both unit suites.
- Relaunch recovery: focused app-shell tests passed 18 tests; final iOS and macOS suites each passed 102 tests with the gated IMAP harness test skipped.

### Completion Notes List

- Created Story 1.8 as a ready-for-dev implementation artifact.
- Explicitly limited this story to first-use iPhone triage arrival.
- Routed completed iPhone onboarding into a native Triage/Search/Compose tab shell while retaining the existing Mac sidebar.
- Added provider-agnostic category summaries, canonical Email GPS ordering, newest-three preview normalization, and a Things-style grouped iPhone list with explicit priority emphasis.
- Added static loading skeletons, an honest empty dashboard that retains all categories, sanitized retryable failure handling, and explicit VoiceOver summary text.
- Added debug-only deterministic empty and populated launch scenarios plus an iOS UI-test target covering post-onboarding routing, global tabs, category content, priority semantics, empty-state copy, accessibility labels, and minimum row sizing.
- Hardened the IMAP onboarding form with explicit focus state, Return-key field chaining, and interactive keyboard dismissal; focused onboarding tests and both complete platform suites remain green.
- Restored completed phone onboarding from the persisted SwiftData mail account so relaunching the app returns to Triage without changing the persistence schema or Mac navigation.

### File List

- `_bmad-output/implementation-artifacts/1-8-show-first-triaged-inbox-on-iphone.md`
- `_bmad-output/implementation-artifacts/sprint-status.yaml`
- `Apps/AskErnestApp/App/Navigation/AppNavigationState.swift`
- `Apps/AskErnestApp/App/Navigation/AppRoute.swift`
- `Apps/AskErnestApp/App/Navigation/AppShellConfiguration.swift`
- `Apps/AskErnestApp/App/AppUITestRuntimeConfiguration.swift`
- `Apps/AskErnestApp/App/AskErnestApp.swift`
- `Apps/AskErnestApp/App/RootView.swift`
- `Features/TriageDashboard/TriageDashboardView.swift`
- `Features/TriageDashboard/GroupedCategorySummaryRow.swift`
- `Features/TriageDashboard/TriageDashboardDataSource.swift`
- `Features/TriageDashboard/TriageDashboardModel.swift`
- `Features/TriageDashboard/TriageDashboardModels.swift`
- `Features/Onboarding/OnboardingEntryView.swift`
- `Tests/AppShellTests/AskErnestAppShellTests.swift`
- `Tests/CoreTests/ArchitectureModuleManifestTests.swift`
- `Tests/OnboardingTests/IMAPOnboardingFlowTests.swift`
- `Tests/TriageDashboardTests/TriageDashboardTests.swift`
- `Tests/UITests/AskErnestFirstInboxUITests.swift`
- `Core/Architecture/ArchitectureModuleManifest.swift`
- `project.yml`
- `AskErnest.xcodeproj/project.pbxproj`

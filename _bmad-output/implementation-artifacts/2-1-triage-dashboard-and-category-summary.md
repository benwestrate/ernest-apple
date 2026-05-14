# Story 2.1: Show the triage dashboard and category summary on iPhone and Mac

Status: ready-for-dev

## Story

As a user,
I want Ask Ernest to open into a clear triage dashboard with category summaries,
so that I can immediately understand what matters and choose where to focus first.

## Acceptance Criteria

1. **Given** a user has at least one connected account and synced mail available
   **When** they open Ask Ernest after onboarding or return to the app
   **Then** the primary triage dashboard is shown as the default destination on iPhone
   **And** the triage workspace is shown as the primary mailbox workspace on Mac.
2. **Given** the triage dashboard is displayed
   **When** category summary rows are rendered
   **Then** the canonical v1 top-level categories are shown using the locked UX direction and UX specification as source of truth
   **And** the highest-priority category is visually emphasized.
3. **Given** a category summary row is displayed
   **When** the row is rendered
   **Then** it includes category identity, count badge, and recent preview content
   **And** the row follows the calm grouped-list information hierarchy rather than dashboard-card presentation.
4. **Given** triage data is still loading or updating
   **When** the dashboard appears
   **Then** the product uses skeleton or inline loading states
   **And** it does not block the user with modal loading UI for normal refresh behavior.
5. **Given** a category has no available items or a recoverable load issue occurs
   **When** the row or dashboard state is shown
   **Then** the product displays explicit empty, updating, or error states consistent with the trust-preserving UX direction
   **And** user-facing errors are understandable without exposing raw system details.
6. **Given** the dashboard is used on iPhone and Mac
   **When** the UI is rendered on each platform
   **Then** the information hierarchy remains consistent across both
   **And** each platform uses native presentation appropriate to touch-first iPhone and keyboard/mouse-first Mac usage.
7. **Given** accessibility is a first-class requirement
   **When** category rows and dashboard navigation are implemented
   **Then** VoiceOver-friendly labels, color-independent meaning, large tap targets, and reduced-motion-aware interaction support are present where relevant.

## Tasks / Subtasks

- [ ] Build dashboard feature state and view models for category summary presentation (AC: 1, 2, 3, 4, 5, 6)
  - [ ] Create feature-owned triage dashboard state using unidirectional data flow.
  - [ ] Define a provider-agnostic category summary view model sourced from unified internal mail models.
  - [ ] Ensure canonical category ordering is owned by the feature and matches locked UX truth.
- [ ] Build reusable grouped category summary row component (AC: 2, 3, 5, 7)
  - [ ] Include category icon, category name, count badge, and recent preview content.
  - [ ] Support row states: needs attention, empty, updating, error, selected.
  - [ ] Add category color variants through the design token layer.
  - [ ] Ensure accessibility labels and color-independent meaning.
- [ ] Implement iPhone dashboard presentation (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Show the triage dashboard as the first destination after onboarding and on later app entry.
  - [ ] Keep Search and Compose globally reachable from primary navigation.
  - [ ] Use grouped-list hierarchy, not dashboard-heavy cards.
- [ ] Implement Mac triage workspace entry presentation (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Render triage as the primary mailbox workspace with native desktop information hierarchy.
  - [ ] Preserve consistent category emphasis and summary behavior with platform-appropriate layout.
- [ ] Implement loading, empty, and recoverable error states (AC: 4, 5)
  - [ ] Use skeleton states for first-load content and inline progress for refresh/update behavior.
  - [ ] Translate technical failures into user-safe, trust-preserving copy.
- [ ] Add tests for dashboard rendering and state behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for category ordering, emphasized priority category, and row state rendering.
  - [ ] UI tests for default dashboard entry on iPhone and triage workspace presence on Mac.
  - [ ] Accessibility checks for labels, tap targets, and non-color-only meaning.

## Dev Notes

### Story Intent

This is the first story in Epic 2 and should establish the user-visible triage dashboard experience, not generic infrastructure. Keep the work tightly scoped to the summary/dashboard surface. Do not absorb category detail, email detail, correction flow, or compose behavior into this story.

### Relevant Requirements

- Epic 2 covers FR6, FR10, FR11, FR12, FR13, FR14, FR15, FR16, FR17, FR18, FR21. This story should primarily advance FR10, FR11, FR12, FR13, FR14, FR15, FR16, and FR17 at the summary level. [Source: _bmad-output/planning-artifacts/epics.md#Epic-2-Triage-Email-into-Clear-Categories-and-Act-on-Priority]
- UX requires a grouped summary list as the home foundation, canonical top-level categories, category rows with icon/name/count/preview, visually emphasized highest-priority category, calm hierarchy, and row states including empty/updating/error/selected. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Chosen-Direction] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Grouped-Category-Summary-Row]
- Architecture maps triage dashboard work to `Features/TriageDashboard` and shared visual primitives to `Core/SharedUI`. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping] [Source: _bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure]

### Architecture Compliance

- Organize code by feature first. Put dashboard-specific UI/state in `Features/TriageDashboard/`; place only genuinely shared components or tokens in `Core/SharedUI/`. [Source: _bmad-output/planning-artifacts/architecture.md#Structure-Patterns]
- Use unidirectional data flow and feature-owned state. Avoid hidden shared mutable state for dashboard rendering. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Consume only unified internal mail/category models. Do not leak Gmail/Outlook/IMAP payload shapes into dashboard UI or state. Provider translation belongs in `Core/ProviderSync` and integrations. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Use camelCase for internal properties and PascalCase for Swift file/type names. [Source: _bmad-output/planning-artifacts/architecture.md#Naming-Patterns]
- Prefer skeleton states and inline progress over blocking spinners/modals for normal loading. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Keep user-facing errors friendly; send technical details to structured logs only. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- Treat the corrected PRD, locked UX direction, and UX specification as canonical v1 category truth, not older shorthand terminology. Canonical top-level Email GPS categories are: Your Name / For You, To Respond, Review, Responded, Waiting On, Receipts / Financials, and Newsletters. User-defined/custom agents belong in a separate agent area, not in the fixed category set. [Source: _bmad-output/planning-artifacts/architecture.md#Gap-Analysis-Results] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Chosen-Direction] [Source: _bmad-output/planning-artifacts/epics.md#UX-Design-Requirements]
- Dashboard UI should feel calm, Apple-native, list-driven, and easy on the eyes. Avoid dashboard-card visual drift. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Design-Rationale] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns]
- Keep information hierarchy consistent across iPhone and Mac while respecting distinct layouts. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Responsive-Strategy]
- Support accessibility from the outset: VoiceOver labels, large targets, reduced-motion awareness, color-independent meaning. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Grouped-Category-Summary-Row]

### Technical Requirements

- The app is a native Swift + SwiftUI + SwiftData multiplatform Apple app. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Persistence is local-first with SwiftData and a full local mail cache; dashboard data should assume local domain-backed rendering rather than direct provider access. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Local-first/offline posture matters. The dashboard should remain useful with previously synced data and should not imply remote dependency for basic summary rendering. [Source: _bmad-output/planning-artifacts/prd.md#Offline-Mode] [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Performance expectations matter: new email should become locally available within 20 seconds under normal conditions and categorization should complete within 2–3 seconds once local. This story should not introduce rendering patterns that undermine quick-glance clarity. [Source: _bmad-output/planning-artifacts/prd.md#Performance]

### Suggested File Targets

These paths are architectural targets, not proof they exist yet:
- `Features/TriageDashboard/TriageDashboardView.swift`
- `Features/TriageDashboard/TriageDashboardViewModel.swift` or equivalent feature state container
- `Core/SharedUI/GroupedCategorySummaryRow.swift`
- related feature tests under `Tests/FeatureTests/` or co-located feature test structure per project setup

### Testing Requirements

- Add feature-level tests for category ordering, priority emphasis, and state rendering. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI coverage for first-view dashboard behavior on iPhone and triage workspace visibility on Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility verification for VoiceOver labels, target sizing, and color-independent meaning. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Scope Boundaries / Anti-Drift

- Do not implement category drill-in, email detail, correction swipe flows, reply/compose flows, or agent settings here.
- Do not invent provider-specific dashboard models.
- Do not use modal loading or raw technical error text.
- Do not change canonical category vocabulary away from the UX/architecture source of truth.

### Project Structure Notes

- Work should align with the documented future structure even if the current repo is still catching up. If exact folders do not yet exist, create the nearest compliant structure rather than inventing a parallel organization. [Source: _bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure]
- No project-context.md was found during discovery.

### References

- `_bmad-output/planning-artifacts/epics.md#Epic-2-Triage-Email-into-Clear-Categories-and-Act-on-Priority`
- `_bmad-output/planning-artifacts/epics.md#UX-Design-Requirements`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Gap-Analysis-Results`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Chosen-Direction`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Grouped-Category-Summary-Row`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/planning-artifacts/prd.md#Offline-Mode`
- `_bmad-output/planning-artifacts/prd.md#Performance`
- `_bmad-output/planning-artifacts/implementation-readiness-report-2026-05-11.md#Summary-and-Recommendations`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- No sprint-status.yaml found during discovery.
- No prior Epic 2 story file exists yet.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created initial implementation-ready story for Epic 2 focused on the triage dashboard summary surface.
- Story deliberately avoids overreaching into category detail and correction flows to preserve independence and sizing.
- This story is intended to start decomposing Epic 2, addressing the readiness gap identified in the implementation readiness report.

### File List

- `_bmad-output/implementation-artifacts/2-1-triage-dashboard-and-category-summary.md`

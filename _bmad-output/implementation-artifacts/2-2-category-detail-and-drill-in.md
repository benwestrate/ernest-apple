# Story 2.2: Open a category and review its email list on iPhone and Mac

Status: ready-for-dev

## Story

As a user,
I want to open a triage category and review the emails inside it,
so that I can move from summary-level clarity into focused action on the messages that matter.

## Acceptance Criteria

1. **Given** the triage dashboard or Mac triage workspace is visible
   **When** the user selects a category summary row
   **Then** the product opens that category’s detail view
   **And** the transition feels native to the current platform.
2. **Given** a category detail view is open
   **When** the email list is rendered
   **Then** it shows emails belonging to the selected category using unified internal mail data
   **And** the list supports quick scanning with readable hierarchy and clear row affordances.
3. **Given** a category detail view is open
   **When** the screen or pane is shown
   **Then** the user can understand which category they are in
   **And** the UI preserves the trust-first information hierarchy from the summary experience.
4. **Given** the user is reviewing a category
   **When** message content for the category is loading, empty, or temporarily unavailable
   **Then** the product shows explicit loading, empty, or recoverable error states
   **And** those states preserve calm, clarity, and forward motion.
5. **Given** the user is on iPhone
   **When** they drill into a category
   **Then** the product uses touch-first navigation into a focused category detail screen
   **And** search and compose remain globally reachable from the primary navigation structure.
6. **Given** the user is on Mac
   **When** they select a category
   **Then** the product updates the native desktop triage workspace appropriately
   **And** the category list, email list, and surrounding information hierarchy remain coherent for keyboard/mouse-first use.
7. **Given** accessibility is required
   **When** the category detail list is implemented
   **Then** it supports VoiceOver-friendly labels, non-color-only meaning, readable hierarchy, and accessible selection behavior.

## Tasks / Subtasks

- [ ] Build category detail feature state and routing from dashboard selection (AC: 1, 3, 5, 6)
  - [ ] Define feature-owned selected-category state.
  - [ ] Support native drill-in on iPhone and platform-appropriate workspace update on Mac.
  - [ ] Preserve category identity across navigation state.
- [ ] Build category detail email list presentation (AC: 2, 3, 7)
  - [ ] Render email rows from unified internal mail models.
  - [ ] Ensure rows are readable, scannable, and consistent with triage hierarchy.
  - [ ] Keep the category context visually clear in the surrounding UI.
- [ ] Implement category-level loading, empty, and recoverable error states (AC: 4)
  - [ ] Use skeletons or inline progress for normal loading.
  - [ ] Provide empty-state messaging that preserves trust and orientation.
  - [ ] Translate technical failures into user-safe error feedback.
- [ ] Preserve global navigation affordances while inside category detail (AC: 5, 6)
  - [ ] Keep search and compose reachable per platform conventions.
  - [ ] Avoid trapping the user inside a category without clear navigation context.
- [ ] Add tests for drill-in and category list behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for selected-category state, list filtering, and empty/error handling.
  - [ ] UI tests for iPhone category drill-in and Mac category workspace updates.
  - [ ] Accessibility checks for row labeling and readable selection state.

## Dev Notes

### Story Intent

This story should convert summary-level triage into focused category review. Keep the scope on opening a category and showing the category’s message list. Do not absorb email detail, recategorization, or reply flows into this story.

### Relationship to Story 2.1

Story 2.1 established the dashboard and grouped category summary surface. Story 2.2 should build directly on that work by turning category selection into a working category detail experience. Reuse the same canonical category vocabulary, feature boundaries, and trust-preserving UI patterns established in 2.1.

### Relevant Requirements

- Epic 2 promises that users can navigate the triage system, open categories, read email, and move through what matters first. This story primarily advances the “open categories” and category-level review portion of that promise while preparing for later email-detail work. [Source: _bmad-output/planning-artifacts/epics.md#Epic-2-Triage-Email-into-Clear-Categories-and-Act-on-Priority]
- This story supports FR6, FR10, FR11, FR12, FR13, FR14, FR15, FR16, and FR17 at the category-view level. [Source: _bmad-output/planning-artifacts/prd.md#Inbox-Clarity--Triage]
- UX requires category drill-in views as focused lists of emails, touch-first navigation on iPhone, native multi-column continuity on Mac, and contextual information hierarchy that reinforces what matters first. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Implementation-Approach] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns]
- Architecture maps category drill-in and correction flows to `Features/CategoryDetail`. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]

### Architecture Compliance

- Put category-detail UI and state in `Features/CategoryDetail/`. Do not overload `Features/TriageDashboard/` with drill-in-specific logic beyond navigation handoff. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Maintain feature-owned state and unidirectional data flow. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Consume unified internal mail/category models only; provider-specific data translation belongs below the feature layer. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Follow naming rules: PascalCase for Swift files/types, camelCase for properties and internal data. [Source: _bmad-output/planning-artifacts/architecture.md#Naming-Patterns]
- Use skeletons and inline progress for loading; keep user-facing errors calm and friendly. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- Preserve the calm, grouped-list, Apple-native hierarchy from the dashboard when moving into category detail. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Design-Rationale]
- iPhone should drill into a focused list view; Mac should preserve multi-column workspace behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Responsive-Strategy] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns]
- Search should remain contextual by default and globally reachable only through explicit navigation patterns; do not invent an always-global search model inside this story. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Search--Filtering-Patterns]
- Maintain accessibility support including readable hierarchy, VoiceOver support, strong contrast clarity, and keyboard accessibility where relevant on Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- The app is native Swift + SwiftUI + SwiftData on iPhone and Mac. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Category detail should be backed by the full local mail cache and unified internal mail domain, not direct provider fetch logic in the view layer. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Offline usefulness matters. Previously synced category content should remain reviewable when connectivity is unavailable. [Source: _bmad-output/planning-artifacts/prd.md#Offline-Mode]
- The product’s trust model requires explicit, understandable failure states rather than silent or ambiguous ones. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]

### Suggested File Targets

- `Features/CategoryDetail/CategoryDetailView.swift`
- `Features/CategoryDetail/CategoryDetailViewModel.swift` or equivalent feature-state type
- `Features/CategoryDetail/CategoryEmailRow.swift` if row logic is feature-specific
- tests in feature-focused test locations aligned to project structure

### Testing Requirements

- Add feature tests for selected-category filtering, category identity preservation, and state transitions. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for native category drill-in behavior on iPhone and workspace update behavior on Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility verification for row labels, readable selection behavior, and navigation clarity. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Scope Boundaries / Anti-Drift

- Do not implement individual email detail surfaces here.
- Do not implement quick swipe reclassification here; that belongs in a later trust/correction story.
- Do not implement reply/compose flows here.
- Do not bypass the unified internal model with provider-specific list rendering.

### Project Structure Notes

- Align with the documented target structure even if the repo is still being established.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/epics.md#Epic-2-Triage-Email-into-Clear-Categories-and-Act-on-Priority`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Implementation-Approach`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Search--Filtering-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/planning-artifacts/prd.md#Inbox-Clarity--Triage`
- `_bmad-output/planning-artifacts/prd.md#Offline-Mode`
- `_bmad-output/planning-artifacts/prd.md#Risk-Mitigations`
- `_bmad-output/implementation-artifacts/2-1-triage-dashboard-and-category-summary.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 2.1 used as prior-story continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 2.2 as the next independent Epic 2 slice focused on category drill-in.
- Deliberately kept email detail, recategorization, and compose/reply out of scope to preserve story sizing.
- Reused Story 2.1 architectural and UX constraints for consistency.

### File List

- `_bmad-output/implementation-artifacts/2-2-category-detail-and-drill-in.md`

# Story 2.6: Preserve triage clarity through offline, empty, and edge-state behavior

Status: ready-for-dev

## Story

As a user,
I want Ask Ernest to stay clear and trustworthy when triage is empty, updating, offline, or partially unavailable,
so that I do not lose confidence when the happy path is interrupted.

## Acceptance Criteria

1. **Given** the user opens the triage dashboard, a category, or an email detail view with no relevant content yet
   **When** the interface is shown
   **Then** the product presents a calm, explicit empty state
   **And** the user understands what the state means without assuming the product is broken.
2. **Given** synced data exists locally but connectivity is unavailable
   **When** the user navigates triage surfaces
   **Then** previously available summary, category, and email content remains usable where possible
   **And** features requiring connectivity or unavailable data are communicated clearly.
3. **Given** local or remote updates are in progress
   **When** triage surfaces refresh during normal use
   **Then** the product uses non-blocking updating states and inline progress where appropriate
   **And** it avoids interruptive loading behavior for normal refresh flows.
4. **Given** part of the triage experience is unavailable, stale, or only partially loaded
   **When** the user views affected content
   **Then** the product distinguishes between available local content and unavailable fresh data
   **And** the user remains oriented about what they can still trust and act on.
5. **Given** a trust-sensitive action or state transition fails during triage use
   **When** failure feedback is shown
   **Then** the message is explicit, calm, and recoverable
   **And** the user is not left in an ambiguous or silently harmful state.
6. **Given** the product is used on iPhone and Mac
   **When** empty, offline, updating, or partial states occur
   **Then** both platforms preserve the same trust-preserving mental model
   **And** each uses native presentation appropriate to its device context.
7. **Given** accessibility is required
   **When** edge states are implemented
   **Then** they remain understandable through VoiceOver, readable hierarchy, color-independent meaning, and keyboard accessibility where relevant.

## Tasks / Subtasks

- [ ] Audit and unify edge-state behavior across Epic 2 surfaces (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Review dashboard, category detail, and email detail states for consistency.
  - [ ] Define a clear distinction between empty, updating, offline, stale, partial, and failed states.
  - [ ] Ensure trust-preserving copy and semantics stay aligned across features.
- [ ] Implement offline and stale-data clarity (AC: 2, 4, 6)
  - [ ] Preserve usability of previously synced local content.
  - [ ] Clearly indicate when current freshness is limited or connectivity-dependent behavior is unavailable.
  - [ ] Avoid implying that missing fresh data means missing local data.
- [ ] Standardize non-blocking refresh behavior (AC: 3)
  - [ ] Use inline progress and non-disruptive updating states.
  - [ ] Remove or avoid normal-flow blocking spinners/modals where they would degrade trust.
- [ ] Standardize recoverable failure feedback (AC: 5, 7)
  - [ ] Ensure error messaging is explicit, user-safe, and actionable.
  - [ ] Preserve retryability or clear next steps where possible.
  - [ ] Ensure accessibility semantics are present for state changes and alerts.
- [ ] Add tests for edge-state behavior across Epic 2 (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for empty/offline/updating/partial/failure state transitions.
  - [ ] UI tests for representative edge states on iPhone and Mac.
  - [ ] Accessibility checks for edge-state comprehension and state announcement behavior.

## Dev Notes

### Story Intent

This story is warranted because Epic 2 is trust-sensitive and heavily dependent on continuity. The core happy-path stories are now defined, but the product’s value depends on remaining calm and understandable when data is missing, stale, or temporarily unavailable. This story should harden the experience rather than add new core functionality.

### Why This Story Is Warranted

The PRD, UX, and architecture repeatedly emphasize that trust is built not only through success states but through understandable recovery and continuity. Epic 2 now has the main flow, but without a dedicated hardening story, empty/offline/partial states are likely to become inconsistent across dashboard, category, and detail surfaces.

### Relationship to Earlier Epic 2 Stories

- Story 2.1 established dashboard summary behavior.
- Story 2.2 established category detail.
- Story 2.3 established email detail.
- Story 2.4 established correction flow.
- Story 2.5 established priority-first continuity.
- Story 2.6 should harden all of those surfaces so the triage experience remains trustworthy off the happy path.

### Relevant Requirements

- PRD requires useful offline behavior, graceful degradation for remote-model-dependent features, and local notifications based on local data. [Source: _bmad-output/planning-artifacts/prd.md#Offline-Mode] [Source: _bmad-output/planning-artifacts/prd.md#Notification-Strategy]
- PRD reliability requirements say failures must preserve trust and recoverability rather than causing silent harmful behavior. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- Architecture requires full local cache support, local-first behavior, skeleton and inline loading states, and user-safe error handling. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture] [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- UX requires calm empty/loading states, explicit failure messaging, useful offline behavior, and trust-preserving feedback patterns across iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Flow-Optimization-Principles] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Responsive-Strategy]

### Architecture Compliance

- Do not create a parallel edge-state framework that bypasses feature boundaries. Standardize behavior through shared patterns/components where truly cross-cutting, while leaving feature ownership intact. [Source: _bmad-output/planning-artifacts/architecture.md#Feature-Boundaries] [Source: _bmad-output/planning-artifacts/architecture.md#Structure-Patterns]
- Maintain feature-owned state and unidirectional data flow when representing empty/offline/updating/partial/failure states. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Keep user-facing errors friendly and technical details separate in logs. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Prefer skeleton states and inline progress over blocking spinners for normal loading. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Preserve local-first behavior and make stale-vs-missing distinctions using canonical local data models rather than provider-specific heuristics in the UI. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]

### UX Guardrails

- Empty and loading states must feel calm, not broken. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Implementation-Approach]
- Errors must be explicit and helpful; success and info should be quiet; warnings should be calm. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- The user should stay useful offline wherever local capabilities allow. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles]
- Maintain coherent information hierarchy across iPhone and Mac even when state-specific presentation differs. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Responsive-Strategy]
- Accessibility must include readable state hierarchy, VoiceOver support, color-independent meaning, and keyboard accessibility where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Local cache and unified internal models are the source of truth for available offline content. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Edge states must not violate runtime decryption, security, or trust boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Authentication--Security]
- Performance expectations still apply: state handling should not slow the path to clarity or turn ordinary refreshes into disruptive waits. [Source: _bmad-output/planning-artifacts/prd.md#Performance]

### Suggested File Targets

- `Features/TriageDashboard/` edge-state refinements
- `Features/CategoryDetail/` edge-state refinements
- `Features/EmailDetail/` edge-state refinements
- optional shared empty/loading/error state primitives in `Core/SharedUI/` if they are genuinely cross-feature
- related feature and UI tests across Epic 2 surfaces

### Testing Requirements

- Add feature tests covering empty, offline, stale, partial, updating, and failure-state transitions. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for representative edge states on both iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for state announcements, hierarchy clarity, and non-color-only meaning. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Scope Boundaries / Anti-Drift

- Do not introduce new major triage capabilities here.
- Do not add push-notification, remote-model, or backend features here.
- Do not over-centralize all feature state in pursuit of consistency.
- Do not replace good feature-specific UX with generic state blobs if nuance is required.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Offline-Mode`
- `_bmad-output/planning-artifacts/prd.md#Notification-Strategy`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/prd.md#Performance`
- `_bmad-output/planning-artifacts/architecture.md#Data-Architecture`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Feature-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Structure-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Authentication--Security`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Flow-Optimization-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Responsive-Strategy`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/2-5-priority-first-triage-pass.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 2.5 used as prior-story continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 2.6 as a warranted hardening/polish story for Epic 2.
- Focused it on consistency across empty, offline, stale, updating, partial, and failure states.
- Kept it as UX and trust hardening, not net-new feature expansion.

### File List

- `_bmad-output/implementation-artifacts/2-6-triage-polish-offline-and-edge-states.md`

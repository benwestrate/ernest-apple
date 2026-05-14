# Story 2.4: Reclassify a miscategorized email and confirm the correction

Status: ready-for-dev

## Story

As a user,
I want to quickly move a miscategorized email into the correct category,
so that I can fix visible triage mistakes immediately and keep my inbox organized.

## Acceptance Criteria

1. **Given** a user is viewing a category email list or email detail view
   **When** they identify a miscategorized email
   **Then** they can initiate a recategorization flow with minimal friction
   **And** the available interaction feels native to the current platform.
2. **Given** the user initiates recategorization
   **When** they choose a new category
   **Then** the product moves the email into the selected category successfully
   **And** the moved email no longer appears in the old category view once the update completes.
3. **Given** a recategorization succeeds
   **When** the operation completes
   **Then** the product gives visible post-action confirmation
   **And** the confirmation feels clear, trust-preserving, and non-disruptive.
4. **Given** a user recategorizes an email
   **When** the action is completed
   **Then** the product emits the minimum correction event needed for later trust and learning workflows
   **And** the user-facing flow does not claim Ernest has learned from the correction yet.
5. **Given** a recategorization fails or cannot complete
   **When** the user attempts the correction
   **Then** the product shows explicit failure feedback
   **And** the user’s intent is preserved or clearly recoverable.
6. **Given** the feature is used on iPhone and Mac
   **When** recategorization is presented
   **Then** the interaction respects touch-first iPhone behavior and keyboard/mouse-first Mac behavior
   **And** the surrounding triage context remains understandable.
7. **Given** accessibility is required
   **When** recategorization controls and confirmation states are implemented
   **Then** the flow supports VoiceOver-friendly labels, color-independent meaning, accessible alternatives to swipe where relevant, and understandable state changes.

## Tasks / Subtasks

- [ ] Build correction interaction entry points from category list and email detail (AC: 1, 6, 7)
  - [ ] Support quick recategorization initiation from the category detail context.
  - [ ] Support a secondary recategorization action from email detail.
  - [ ] Provide accessible alternatives where swipe is not available or appropriate.
- [ ] Build category selection and move workflow (AC: 2, 6)
  - [ ] Present the canonical target category choices using v1 category truth.
  - [ ] Move the selected message using unified internal models and feature-safe orchestration.
  - [ ] Update source and destination category state coherently after completion.
- [ ] Implement success confirmation behavior (AC: 3)
  - [ ] Show visible post-action confirmation using trust-preserving, non-disruptive feedback.
  - [ ] Ensure the message visibly leaves the old category context when the move succeeds.
- [ ] Emit minimal correction event for later trust and learning workflows (AC: 4)
  - [ ] Emit only the minimum event needed for later Epic 4 learning and audit workflows.
  - [ ] Avoid user-facing claims that Ernest has learned from the correction in this story.
- [ ] Implement explicit failure and recovery behavior (AC: 5)
  - [ ] Surface understandable failure states without leaking raw technical details.
  - [ ] Preserve user intent where possible so the correction can be retried.
- [ ] Add tests for correction flow behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for category change state, source/destination updates, and recoverable failure behavior.
  - [ ] UI tests for iPhone and Mac correction entry points.
  - [ ] Accessibility checks for swipe alternatives, labels, and confirmation/failure comprehension.

## Dev Notes

### Story Intent

This story is the immediate triage correction slice for Epic 2. The user must be able to move a miscategorized email quickly, see that the move worked, and keep the visible triage state accurate. Keep structured learning, audit semantics, and trust-recovery ownership in Epic 4.

### Relationship to Earlier Epic 2 Stories

- Story 2.1 established the dashboard summary surface.
- Story 2.2 established category drill-in.
- Story 2.3 established email detail and “Why this is here.”
- Story 2.4 should now add the recategorization action across category detail and email detail while preserving context and trust.

### Relevant Requirements

- This story supports the immediate recategorization behavior needed by Epic 2 triage flows. FR41, FR42, FR43, and FR48 remain owned by Epic 4; this story only emits the minimum correction event needed for those later trust and learning workflows. [Source: _bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency] [Source: _bmad-output/planning-artifacts/prd.md#Journey-Requirements-Summary]
- UX explicitly requires the iPhone category detail screen to support swipe-driven recategorization with visible post-action confirmation, and to provide explicit failure feedback when recategorization fails. [Source: _bmad-output/planning-artifacts/epics.md#UX-Design-Requirements]
- UX defines the correction flow as a foundational trust loop: quick swipe, choose correct category, immediate move, background learning, and explicit failure recovery. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Misclassification-Correction--Learning-Loop]
- Architecture maps category drill-in and correction flows to `Features/CategoryDetail`. Structured learning and audit/trust recording are handled by later Epic 4 stories and the trust/AI/entitlement contract artifact. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries] [Source: _bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md]

### Architecture Compliance

- Put category-list correction orchestration in `Features/CategoryDetail/` and email-detail entry integration in `Features/EmailDetail/` only as needed for user entry points; do not duplicate core correction logic across features. Centralize shared orchestration behind feature-safe boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Feature-Boundaries]
- Use unified internal models only. Do not encode provider-specific move behavior directly in UI layers. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Emit the minimum correction event required by the trust/AI/entitlement contract artifact without implementing the full learning or audit-history behavior in this story. [Source: _bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md]
- Maintain feature-owned state, unidirectional flow, and user-safe error handling. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Keep remote-vs-local complexity hidden unless required; this interaction should feel immediate and local-first. [Source: _bmad-output/planning-artifacts/architecture.md#Frontend--Client-Architecture]

### UX Guardrails

- Correction must be fast, obvious, and low-friction. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Misclassification-Correction--Learning-Loop]
- The product should provide visible confirmation on success and explicit failure feedback when a move fails. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Journey-Patterns] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- Use banners/toasts for most success and informational feedback; use modals when recovery input or action is required. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- Support swipe alternatives and accessible controls so correction is not dependent on gesture-only interaction. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Grouped-Category-Summary-Row] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Keep the user oriented: after correction, they should understand what changed and where the message went. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Flow-Optimization-Principles]

### Technical Requirements

- Use native Swift + SwiftUI + SwiftData stack and feature-first organization. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Correction state should update local canonical models coherently so offline/local-first behavior remains trustworthy. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Trust-sensitive learning and audit handling should follow the trust/AI/entitlement contract artifact and remain owned by Epic 4 stories. [Source: _bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md]
- Failure must preserve recoverability and avoid silent harmful behavior. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- The product’s trust posture depends on easy correction more than perfect accuracy. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]

### Suggested File Targets

- `Features/CategoryDetail/CategoryRecategorizationController.swift` or equivalent feature orchestration type
- `Features/CategoryDetail/RecategorizationActionSheet.swift` or equivalent category picker UI
- `Features/EmailDetail/` integration point for “Not for You” / recategorization entry
- `Core/AuditTrust/` integration for structured correction event capture
- related feature tests in the project’s feature test structure

### Testing Requirements

- Add feature tests for successful move behavior, source-category removal, destination-category update, preserved retry intent, no premature learning claim, and minimal correction event emission. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization] [Source: _bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md]
- Add UI tests for quick correction on iPhone and equivalent entry on Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for gesture alternatives, labels, and understandable feedback states. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Scope Boundaries / Anti-Drift

- Do not implement the full audit history UI here.
- Do not implement structured learning-signal capture here beyond the minimal correction event.
- Do not implement deep preference management or agent-rule editing here.
- Do not claim Ernest has learned from the correction in this story.
- Do not add reply/compose behavior here.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still being established.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency`
- `_bmad-output/planning-artifacts/prd.md#Journey-Requirements-Summary`
- `_bmad-output/planning-artifacts/prd.md#Risk-Mitigations`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Misclassification-Correction--Learning-Loop`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/2-3-email-detail-reading-surface.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 2.3 used as prior-story continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 2.4 as the correction loop slice for Epic 2.
- Balanced Epic 2 triage needs with Epic 4 trust/audit responsibilities by keeping this story lightweight and implementation-focused.
- Updated Story 2.4 through approved Correct Course proposal to own immediate recategorization only and leave structured learning/audit semantics to Epic 4.
- Kept deep audit UI and advanced preference teaching out of scope.

### File List

- `_bmad-output/implementation-artifacts/2-4-quick-recategorization-and-correction.md`

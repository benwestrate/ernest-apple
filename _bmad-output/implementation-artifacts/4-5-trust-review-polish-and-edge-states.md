# Story 4.5: Preserve trust through review, explanation, audit, and recovery edge states

Status: ready-for-dev

## Story

As a user,
I want explanation, correction-learning, audit, and recovery flows to stay understandable when information is incomplete or something goes wrong,
so that I can continue trusting Ernest even outside the happy path.

## Acceptance Criteria

1. **Given** the user is using explanation, provenance, correction-learning, audit, or recovery surfaces
   **When** information is partial, unavailable, stale, unresolved, or failed
   **Then** the product presents explicit, calm, user-safe feedback
   **And** the user understands what is known, what is not known, and what they can do next.
2. **Given** trust-related data is incomplete or delayed
   **When** the product renders the relevant surface
   **Then** it distinguishes between missing data, stale data, unavailable detail, and unresolved state
   **And** it does not imply stronger certainty than the system actually has.
3. **Given** a trust surface is partially usable even when some supporting data is unavailable
   **When** the user continues their review or recovery flow
   **Then** the product preserves the useful parts of the experience
   **And** the user is not blocked unnecessarily from moving forward.
4. **Given** the product is used on iPhone and Mac
   **When** trust-surface edge states occur
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
5. **Given** accessibility is required
   **When** trust-surface edge-state messaging and navigation are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
6. **Given** trust-related records back these surfaces
   **When** edge states are shown
   **Then** user-facing messaging remains grounded in approved trust/audit data and known limitations
   **And** the implementation does not fabricate completeness, confidence, or resolution.
7. **Given** the user exits or pauses a trust-review or recovery path during an edge state
   **When** they continue elsewhere in the product
   **Then** the resulting state remains understandable and safe
   **And** the product does not leave behind misleading trust cues.

## Tasks / Subtasks

- [ ] Audit and unify edge-state handling across Epic 4 surfaces (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Review explanation, provenance, correction-learning, audit, and recovery states for consistency.
  - [ ] Define clear distinctions among partial, stale, unavailable, unresolved, failed, and safe-to-continue states.
  - [ ] Align feedback behavior across iPhone and Mac.
- [ ] Preserve partially useful trust flows without false certainty (AC: 2, 3, 6, 7)
  - [ ] Ensure users can still act on trustworthy portions of a surface when some details are missing.
  - [ ] Prevent the UI from overstating confidence or completeness.
  - [ ] Preserve safe continuation or exit paths.
- [ ] Standardize trust-safe messaging and navigation behavior (AC: 1, 4, 5)
  - [ ] Keep copy explicit, calm, and user-safe.
  - [ ] Preserve consistent accessibility semantics and focus/navigation behavior.
- [ ] Ground edge-state rendering in approved trust/audit data boundaries (AC: 6)
  - [ ] Ensure missing or partial state messaging is based on known data limitations.
  - [ ] Avoid UI-only inferred certainty that cannot be traced to system state.
- [ ] Add tests for Epic 4 edge-state behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for honest uncertainty handling, partial usability, and safe continuation semantics.
  - [ ] UI tests for representative edge states on iPhone and Mac.
  - [ ] Accessibility checks for messaging clarity, labels, and focus behavior.

## Dev Notes

### Story Intent

This story is the hardening and polish story for Epic 4. The core trust surfaces are already defined in Stories 4.1–4.4, but the product’s credibility depends on how honestly and calmly those surfaces behave when explanation data is incomplete, audit history is partial, or recovery is only partly possible. This story should make trust-review behavior resilient rather than brittle.

### Why This Story Is Warranted

Epic 4 is almost entirely about trust. That means ambiguity, partial data, and false certainty are product failures, not just implementation details. A dedicated edge-state story is warranted to ensure the trust surfaces behave consistently and honestly under imperfect real-world conditions.

### Relationship to Earlier Epic 4 Stories

- Story 4.1 established explanation and provenance.
- Story 4.2 established correction-learning signals.
- Story 4.3 established audit history review.
- Story 4.4 established recovery flow coordination.
- Story 4.5 should harden those surfaces and make their edge-state behavior coherent.

### Relevant Requirements

- PRD reliability requirements say failure should preserve trust and recoverability rather than causing silent harmful behavior. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- PRD risk mitigations emphasize transparent, reviewable, and understandable AI behavior. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]
- Architecture requires trust-preserving failure handling, explainability surfaces, and local-first auditability of AI actions. [Source: _bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified] [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- UX requires explicit failure messaging, calm feedback, and trust earned through interaction. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]

### Architecture Compliance

- Do not build a separate trust-state engine that bypasses feature ownership; standardize through patterns while keeping explanation, audit, and recovery features responsible for their own state. [Source: _bmad-output/planning-artifacts/architecture.md#Feature-Boundaries] [Source: _bmad-output/planning-artifacts/architecture.md#Structure-Patterns]
- Maintain feature-owned state and unidirectional data flow. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Keep user-facing messages honest and technical details separated into logs/trust layers. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Ground trust-surface edge states in approved audit/trust records and known limitations. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Preserve traceability and local-first trust semantics even when surfaces are incomplete. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]

### UX Guardrails

- Trust must be earned through interaction; overstating certainty is a UX failure. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]
- Users should feel helped, not managed, even when the system is limited. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Desired-Emotional-Response]
- Error and limitation messaging must be explicit, calm, and actionable. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- The surface should remain calm, readable, and accessible across iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Local-first trust and audit data should continue to power useful behavior offline where records are available. [Source: _bmad-output/planning-artifacts/prd.md#Offline-Mode]
- Missing or stale trust detail must not be conflated with “nothing happened.” [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- Edge-state handling must preserve honest distinction between known facts, unavailable facts, and unresolved interpretation. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]

### Suggested File Targets

- edge-state refinements in `Features/EmailDetail/`, `Features/CategoryDetail/`, and `Features/AuditHistory/` as relevant to trust surfaces
- optional shared trust-state messaging primitives in `Core/SharedUI/` if genuinely cross-feature
- `Core/AuditTrust/` support for known limitation and partial-data state exposure
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for partial-data honesty, safe continuation, and non-blocking trust-surface behavior. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for representative trust-surface edge states on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for limitation messaging, hierarchy, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring the UI never claims confidence, completeness, or resolution beyond what the underlying records support. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]

### Scope Boundaries / Anti-Drift

- Do not add new trust features here.
- Do not turn edge-state hardening into a generic logging UI expansion.
- Do not overcentralize all feature logic just to standardize copy.
- Do not collapse nuanced trust states into vague generic error banners.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/prd.md#Risk-Mitigations`
- `_bmad-output/planning-artifacts/prd.md#Offline-Mode`
- `_bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/architecture.md#Feature-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Structure-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Desired-Emotional-Response`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/4-4-trust-recovery-when-ernest-is-wrong.md`
- `_bmad-output/implementation-artifacts/4-3-audit-log-timeline.md`
- `_bmad-output/implementation-artifacts/4-2-correction-learning-signals.md`
- `_bmad-output/implementation-artifacts/4-1-explanation-and-action-provenance.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Stories 4.1–4.4 used as trust-surface continuity sources.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 4.5 as the Epic 4 hardening/polish story for trust-surface edge states.
- Focused it on honest uncertainty, partial usability, and safe continuation.
- Kept it as polish/recovery scope rather than feature expansion.

### File List

- `_bmad-output/implementation-artifacts/4-5-trust-review-polish-and-edge-states.md`

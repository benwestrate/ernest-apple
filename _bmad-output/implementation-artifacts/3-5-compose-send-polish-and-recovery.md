# Story 3.5: Preserve trust through compose, send, and recovery edge states

Status: ready-for-dev

## Story

As a user,
I want compose, reply, attachment, AI drafting, and send flows to remain understandable when something goes wrong,
so that I can continue email work without losing trust or progress.

## Acceptance Criteria

1. **Given** the user is composing, replying, attaching files/photos, requesting AI draft help, or preparing to send
   **When** an empty, unavailable, denied, stale, partial, or failed state occurs
   **Then** the product shows explicit, calm, user-safe feedback
   **And** the user understands what happened and what they can do next.
2. **Given** a failure or interruption occurs during compose-related work
   **When** the user remains in or returns to the compose flow
   **Then** the product preserves draft continuity wherever possible
   **And** the user is not forced to restart unnecessarily.
3. **Given** AI drafting, attachment, or send behavior is unavailable because of permissions, settings, connectivity, or runtime limitations
   **When** the limitation is presented
   **Then** the product distinguishes between unavailable assistance and the user’s ability to continue manually
   **And** manual email work remains possible.
4. **Given** the user is on iPhone or Mac
   **When** compose/send edge states are shown
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
5. **Given** a trust-sensitive action such as send, attachment handling, or AI draft generation succeeds or fails
   **When** the outcome is shown
   **Then** the product avoids ambiguity about what actually happened
   **And** no state implies that an email was sent, changed, or enhanced when it was not.
6. **Given** accessibility is required
   **When** edge-state copy, alerts, confirmations, and recovery paths are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, focus order, and keyboard accessibility where relevant.
7. **Given** trust-sensitive compose/send events occur
   **When** the system records them through approved boundaries
   **Then** the event capture remains consistent with the product’s trust and audit posture
   **And** error handling does not leak raw technical details into the user-facing experience.

## Tasks / Subtasks

- [ ] Audit and unify edge-state handling across Epic 3 surfaces (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Review compose, reply, attachments, AI drafting, and send states for consistency.
  - [ ] Define clear distinctions between denied, unavailable, partial, failed, stale, and successful outcomes.
  - [ ] Align feedback patterns across iPhone and Mac.
- [ ] Preserve draft continuity and manual fallback behavior (AC: 2, 3)
  - [ ] Ensure compose state survives recoverable failures where possible.
  - [ ] Keep manual drafting possible when AI, attachments, or send-adjacent helpers are unavailable.
- [ ] Standardize trust-safe confirmations and failures (AC: 1, 5, 7)
  - [ ] Make success/failure outcomes explicit and non-ambiguous.
  - [ ] Prevent wording or UI from implying a send or change that did not occur.
  - [ ] Preserve user-safe copy and technical-log separation.
- [ ] Standardize accessibility semantics for recovery paths (AC: 6)
  - [ ] Ensure alerts, banners, confirmations, and retry paths are understandable through assistive technologies.
  - [ ] Preserve proper focus order and keyboard support where relevant.
- [ ] Add tests for compose/send recovery behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for draft continuity, manual fallback, and explicit outcome semantics.
  - [ ] UI tests for representative edge states on iPhone and Mac.
  - [ ] Accessibility checks for recovery messaging and focus behavior.

## Dev Notes

### Story Intent

This story is the hardening and trust-polish story for Epic 3. The main capabilities are already defined in Stories 3.1–3.4, but compose and send are among the most trust-sensitive interactions in the product. This story should ensure the user never loses progress, never misreads what happened, and never feels the app acted on their behalf when an edge case occurs.

### Why This Story Is Warranted

Epic 3 includes explicit send boundaries, attachments, and AI-assisted drafting. Those surfaces create a wide range of recoverability and ambiguity risks. Without a dedicated edge-state story, the happy-path implementation could still leave serious trust gaps around send outcome clarity, permission denials, model unavailability, and draft continuity.

### Relationship to Earlier Epic 3 Stories

- Story 3.1 established compose/reply entry and editor shell.
- Story 3.2 established explicit send boundaries.
- Story 3.3 established attachment handling.
- Story 3.4 established AI-assisted draft replies.
- Story 3.5 should harden those flows and unify their trust-sensitive recovery behavior.

### Relevant Requirements

- PRD reliability requirements say failures must preserve trust and recoverability rather than causing silent harmful behavior. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- PRD technical success emphasizes correctable behavior and explicit trust guarantees around email handling. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Success]
- PRD technical constraints and security posture require explicit permission boundaries, especially around send and external AI. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints] [Source: _bmad-output/planning-artifacts/prd.md#Security]
- Architecture requires friendly user-facing errors, structured technical logging, local-first audit/trust capture, and trust-sensitive action recording. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- UX requires feedback that is clear, helpful, calm, and trust-preserving, not hidden or alarming. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]

### Architecture Compliance

- Do not create a separate monolithic recovery system that breaks feature ownership. Compose, attachment, AI, and send features should keep owning their state while following shared cross-cutting patterns. [Source: _bmad-output/planning-artifacts/architecture.md#Feature-Boundaries] [Source: _bmad-output/planning-artifacts/architecture.md#Structure-Patterns]
- Maintain feature-owned state and unidirectional data flow for recovery and edge-state handling. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Keep user-facing errors friendly and technical details separate in logs. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Record trust-sensitive events through local-first audit/trust boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Preserve provider-agnostic UI and AI/runtime boundaries even during failure handling. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]

### UX Guardrails

- The product should never feel dangerous; ambiguity about send or AI behavior is a trust failure. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles]
- Users should feel helped, not managed, and should retain peace of mind even when something goes wrong. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Desired-Emotional-Response] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]
- Use clear and affirming success feedback, helpful error feedback, and calm warnings. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- Accessibility must include understandable alerts, readable hierarchy, focus behavior, and keyboard support where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Draft state continuity should be preserved across recoverable local failures where feasible. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Remote AI unavailability, permission denials, and provider send failures must not block manual email work beyond what is inherently impossible. [Source: _bmad-output/planning-artifacts/prd.md#Offline-Mode] [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- Event and audit capture should use structured trust-safe records without exposing raw backend/provider/model errors in the user experience. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### Suggested File Targets

- `Features/Compose/` recovery and edge-state refinements
- attachment and AI draft recovery refinements inside existing Epic 3 feature surfaces
- optional shared user-safe feedback primitives in `Core/SharedUI/` only if genuinely cross-feature
- `Core/AuditTrust/` refinements for consistent trust-sensitive event capture
- related tests across Epic 3 surfaces

### Testing Requirements

- Add feature tests for draft continuity, explicit outcome semantics, and manual fallback continuity. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for representative edge cases across compose/send flows on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for alerts, confirmations, banners, retry states, and focus order. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust-boundary tests ensuring the UI never implies success or send completion when the action did not complete. [Source: _bmad-output/implementation-artifacts/3-2-safe-send-with-explicit-permission.md]

### Scope Boundaries / Anti-Drift

- Do not add new compose features here.
- Do not expand into delete, advanced workflow automation, or broader model-management UI.
- Do not centralize all feature logic just to standardize copy.
- Do not weaken the distinction between AI suggestion, draft state, and actual send state.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/prd.md#Technical-Success`
- `_bmad-output/planning-artifacts/prd.md#Technical-Constraints`
- `_bmad-output/planning-artifacts/prd.md#Security`
- `_bmad-output/planning-artifacts/prd.md#Offline-Mode`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/architecture.md#Feature-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Structure-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Desired-Emotional-Response`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/3-4-ai-assisted-draft-replies.md`
- `_bmad-output/implementation-artifacts/3-2-safe-send-with-explicit-permission.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 3.4 used as prior-story continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 3.5 as the Epic 3 hardening and recovery story.
- Focused it on trust-preserving failure clarity, manual fallback, and draft continuity.
- Kept it as polish/recovery scope rather than new feature expansion.

### File List

- `_bmad-output/implementation-artifacts/3-5-compose-send-polish-and-recovery.md`

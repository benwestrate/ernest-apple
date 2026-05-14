# Story 4.2: Turn user corrections into structured learning signals

Status: ready-for-dev

## Story

As a user,
I want Ernest to learn from the corrections I make,
so that future categorization becomes more useful without requiring me to manage a complex training system.

## Acceptance Criteria

1. **Given** a user reclassifies or corrects a miscategorized email
   **When** the correction is completed
   **Then** the system records the correction as a structured learning signal
   **And** the user does not need to perform extra training steps in v1.
2. **Given** a correction is recorded as a learning signal
   **When** the signal is stored or prepared for later use
   **Then** it is linked to the relevant category/action context
   **And** it remains traceable through approved trust/audit boundaries.
3. **Given** the product presents the outcome of a correction
   **When** the correction succeeds
   **Then** the user receives confirmation that preserves the sense that Ernest will improve from that action over time
   **And** the product does not overclaim certainty about future behavior.
4. **Given** the system cannot record or retain a correction signal successfully
   **When** the failure occurs
   **Then** the user-facing correction outcome remains understandable and recoverable
   **And** the product does not falsely imply that learning occurred when it did not.
5. **Given** the product is used on iPhone and Mac
   **When** correction-learning behavior is triggered
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
6. **Given** accessibility is required
   **When** correction-learning feedback and related states are shown
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
7. **Given** learning from correction is a trust-sensitive system behavior
   **When** the correction signal is recorded or fails
   **Then** the action is captured through approved audit/trust boundaries
   **And** the implementation preserves user control, recoverability, and transparency.

## Tasks / Subtasks

- [ ] Define structured correction-learning signal capture (AC: 1, 2, 7)
  - [ ] Capture correction outcome as structured data rather than ad hoc UI-only state.
  - [ ] Link the signal to relevant category/message/action context.
  - [ ] Route signal capture through approved trust/audit boundaries.
- [ ] Integrate correction-learning capture with existing correction flow (AC: 1, 3, 5)
  - [ ] Build on the correction behavior established in Story 2.4.
  - [ ] Preserve lightweight user interaction with no extra training ceremony.
  - [ ] Keep platform behavior coherent on iPhone and Mac.
- [ ] Implement user-facing feedback about learning outcome (AC: 3, 4, 6)
  - [ ] Show confirmation that suggests future improvement without overclaiming certainty.
  - [ ] If capture fails, present explicit, honest, recoverable feedback.
- [ ] Handle persistence or downstream-preparation failures safely (AC: 2, 4, 7)
  - [ ] Ensure failure to retain the signal does not falsely imply future learning.
  - [ ] Preserve user trust and recoverability even when back-end or local persistence steps fail.
- [ ] Add tests for correction-learning behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for signal creation, context linkage, honest success/failure semantics, and fallback behavior.
  - [ ] UI tests for correction feedback on iPhone and Mac.
  - [ ] Accessibility checks for feedback clarity and focus behavior.

## Dev Notes

### Story Intent

This story should turn the user’s correction action into a real, structured learning input while keeping the user experience lightweight. The user should feel that Ernest can improve from correction, but the product must stay modest and truthful about what has actually been recorded and what is merely expected to improve later.

### Relationship to Earlier Work

- Story 2.4 introduced quick recategorization and lightweight learning/audit hooks.
- Story 4.2 should formalize those hooks into a proper structured learning-signal capability.
- Story 4.1 introduced explanation/provenance surfaces; Story 4.2 complements that by making correction outcomes part of the trustable system record.

### Relevant Requirements

- FR42 requires that users can tell Ernest how similar email should be categorized in the future. [Source: _bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency]
- FR43 requires that users can teach Ernest their preferences through corrective actions. [Source: _bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency]
- PRD risk mitigations state that trust depends less on perfect accuracy than on easy correction and improvement over time. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]
- UX defines recategorization plus automatic learning in the background as a foundational trust loop. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Misclassification-Correction--Learning-Loop]
- Architecture identifies correction-loop learning and preference adaptation as cross-cutting concerns, with audit/trust and AI runtime boundaries relevant to implementation. [Source: _bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]

### Architecture Compliance

- Keep UI-level correction invocation in feature surfaces, but record learning signals through approved trust/audit and runtime boundaries rather than unstructured UI state. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Maintain structured event naming and local-first audit/trust capture. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Preserve provider-agnostic and model-agnostic signal capture based on unified internal models. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Keep user-facing feedback honest and technical details separated in logs. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Maintain feature-owned state and unidirectional data flow for feedback and correction outcomes. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]

### UX Guardrails

- Correction should remain fast, obvious, and low-friction. Learning should happen in the background, not through a heavy setup flow. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Misclassification-Correction--Learning-Loop]
- The product should make users feel that Ernest is trying to help them improve the system rather than forcing them to manage it. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Desired-Emotional-Response]
- Do not overclaim future improvement or create magical-thinking copy. Trust comes from honest, modest feedback. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]
- Keep feedback clear, calm, and recoverable. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- Preserve accessibility for status and feedback messaging. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Structured learning signals should integrate with local-first storage/audit semantics and later AI runtime consumption paths. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture] [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Correction-learning signal shape, allowed v1 learning claims, audit linkage, and failure semantics must follow the trust/AI/entitlement contract artifact. [Source: _bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md]
- Failure to capture a learning signal must not break the primary correction outcome or suggest false success. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- The distinction between user correction, system learning signal, and eventual future behavior should remain explicit. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]

### Suggested File Targets

- correction-learning integration updates around `Features/CategoryDetail/` and `Features/EmailDetail/` entry points as needed
- `Core/AuditTrust/` structured correction signal capture
- `Core/AIAgentRuntime/` or adjacent domain boundary for future-consumable learning signal intake
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for structured signal creation, context linkage, and honest success/failure user feedback. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for correction-learning confirmation and failure messaging on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for feedback comprehension and focus order. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring the system never claims a learning outcome if signal capture failed. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Scope Boundaries / Anti-Drift

- Do not build a full user-facing preference editor here.
- Do not claim or prove measurable categorization improvement in this story.
- Do not broaden this into model-management or advanced agent-training UI.
- Do not weaken the lightweight correction UX by adding ceremony.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency`
- `_bmad-output/planning-artifacts/prd.md#Risk-Mitigations`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Data-Architecture`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Misclassification-Correction--Learning-Loop`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Desired-Emotional-Response`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md`
- `_bmad-output/implementation-artifacts/2-4-quick-recategorization-and-correction.md`
- `_bmad-output/implementation-artifacts/4-1-explanation-and-action-provenance.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 2.4 used as correction-flow continuity source.
- Story 4.1 used as trust-surface continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 4.2 to formalize correction outcomes into structured learning signals.
- Preserved lightweight UX while requiring honest trust/audit-backed capture semantics.
- Kept deeper preference-editing and measurable learning-performance claims out of scope.
- Updated Story 4.2 through approved Correct Course proposal to reference the trust/AI/entitlement contract artifact.

### File List

- `_bmad-output/implementation-artifacts/4-2-correction-learning-signals.md`

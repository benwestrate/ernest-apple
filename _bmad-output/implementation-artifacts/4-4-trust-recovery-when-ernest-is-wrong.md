# Story 4.4: Recover cleanly when Ernest gets something wrong

Status: ready-for-dev

## Story

As a user,
I want to recover quickly and confidently when Ernest makes a mistake,
so that I can continue using the product without losing trust.

## Acceptance Criteria

1. **Given** a user encounters a miscategorized, misleading, or otherwise incorrect Ernest outcome
   **When** they attempt to recover
   **Then** the product provides a clear path to understand, correct, or move past the issue
   **And** the user is not left in confusion about what to do next.
2. **Given** Ernest gets something wrong in a trust-sensitive context
   **When** the recovery flow is shown
   **Then** the product presents recovery in calm, understandable, confidence-restoring language
   **And** it avoids blame-shifting or opaque AI wording.
3. **Given** the user uses explanation, correction, or audit surfaces during recovery
   **When** they move through the flow
   **Then** those surfaces work together coherently
   **And** the user can understand what happened, what changed, and what will happen next.
4. **Given** a recovery attempt itself is partial, limited, or fails
   **When** that limitation occurs
   **Then** the product communicates the limitation explicitly
   **And** the user still has a safe path forward without false certainty.
5. **Given** the product is used on iPhone and Mac
   **When** recovery flows are presented
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
6. **Given** accessibility is required
   **When** recovery guidance, feedback, and navigation are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
7. **Given** recovery involves trust-sensitive system actions or records
   **When** the user completes or abandons a recovery path
   **Then** the resulting state remains traceable through approved trust/audit boundaries
   **And** the implementation preserves honesty, recoverability, and user control.

## Tasks / Subtasks

- [ ] Define cohesive recovery flow entry points from trust surfaces (AC: 1, 3, 5, 6)
  - [ ] Provide clear ways to enter recovery from explanation, correction, and audit contexts.
  - [ ] Preserve orientation so users understand why they are in recovery.
  - [ ] Ensure platform-appropriate presentation on iPhone and Mac.
- [ ] Build trust-preserving recovery guidance and state transitions (AC: 1, 2, 3, 4)
  - [ ] Present recovery guidance in calm, understandable language.
  - [ ] Coordinate explanation, correction, and audit surfaces so they feel like one recovery journey.
  - [ ] Explicitly disclose partial or failed recovery limits.
- [ ] Preserve safe forward paths when recovery is incomplete (AC: 4, 7)
  - [ ] Ensure the user can still continue, retry, or safely leave the recovery flow.
  - [ ] Avoid UI states that imply a problem is fully resolved when it is not.
- [ ] Connect recovery outcomes to approved trust/audit boundaries (AC: 7)
  - [ ] Record relevant recovery actions or state transitions through approved trust mechanisms.
  - [ ] Preserve traceability without turning the recovery surface into a raw log interface.
- [ ] Add tests for recovery behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for coherent recovery routing, partial-recovery disclosure, and safe forward paths.
  - [ ] UI tests for recovery entry/use on iPhone and Mac.
  - [ ] Accessibility checks for guidance clarity and navigation behavior.

## Dev Notes

### Story Intent

This story is about restoring user confidence when Ernest is wrong. It is not only about enabling correction; it is about making the overall recovery journey understandable, calm, and honest. The user should feel that the system is helping them regain clarity—not asking them to debug AI behavior.

### Relationship to Earlier Work

- Story 4.1 established explanation and provenance.
- Story 4.2 established correction learning signals.
- Story 4.3 established audit history review.
- Story 4.4 should tie those surfaces together into a coherent recovery journey for trust failures and misbehavior.

### Relevant Requirements

- FR48 requires that users can understand and recover from AI mistakes without losing trust in the product. This story directly targets that requirement. [Source: _bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency]
- PRD journey requirements summary explicitly calls for misclassification recovery and correction. [Source: _bmad-output/planning-artifacts/prd.md#Journey-Requirements-Summary]
- PRD risk mitigations emphasize that mistakes must be understandable, recoverable, and improvable over time. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]
- UX emotional journey says that when something goes wrong, users should feel Ernest is trying to help them correct the problem rather than work against them. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Desired-Emotional-Response]
- Architecture identifies trust-preserving failure handling, explainability surfaces, correction-loop learning, and audit trust systems as cross-cutting concerns. [Source: _bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified]

### Architecture Compliance

- Keep recovery UI within relevant feature surfaces while coordinating through explicit boundaries; do not create a hidden monolithic recovery engine that breaks feature ownership. [Source: _bmad-output/planning-artifacts/architecture.md#Feature-Boundaries] [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Use approved explanation, correction, and audit data sources rather than reconstructing unsupported recovery narratives in UI state. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Maintain feature-owned state and unidirectional data flow for recovery routing and status. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Keep user-facing recovery guidance friendly and honest while technical details remain in trust/log layers. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Preserve traceability for meaningful recovery actions through local-first audit/trust boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]

### UX Guardrails

- Recovery should feel confidence-restoring, not punitive or overwhelming. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Desired-Emotional-Response]
- The user should feel helped, not managed. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]
- Feedback must be clear, helpful, and calm; limitations should be explicit. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- Trust must be earned through interaction, so the recovery experience should be honest about what is known, what changed, and what remains unresolved. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]
- Accessibility must preserve readable hierarchy, VoiceOver clarity, and keyboard-friendly navigation where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Recovery should remain useful offline wherever local explanation/audit/correction data exists. [Source: _bmad-output/planning-artifacts/prd.md#Offline-Mode]
- Reliability requires avoiding silent harmful behavior and preserving recoverability. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- The system should avoid false certainty in recovery outcomes just as it does in explanation and audit surfaces. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]

### Suggested File Targets

- recovery flow coordination updates in `Features/CategoryDetail/`, `Features/EmailDetail/`, and `Features/AuditHistory/` as needed
- optional lightweight shared trust-recovery presentation primitives in `Core/SharedUI/` if genuinely cross-feature
- `Core/AuditTrust/` integration for recording meaningful recovery state transitions
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for recovery entry routing, explanation/correction/audit coordination, and partial-recovery honesty. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for recovery flows on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for recovery guidance comprehension and navigation/focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring the recovery UI never claims a problem is resolved when supporting data or actions indicate otherwise. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Scope Boundaries / Anti-Drift

- Do not create a raw troubleshooting console.
- Do not turn recovery into a settings-heavy workflow.
- Do not overcentralize feature state just to coordinate recovery copy.
- Do not promise future improvement or resolution beyond what the system can actually support.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency`
- `_bmad-output/planning-artifacts/prd.md#Journey-Requirements-Summary`
- `_bmad-output/planning-artifacts/prd.md#Risk-Mitigations`
- `_bmad-output/planning-artifacts/prd.md#Offline-Mode`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified`
- `_bmad-output/planning-artifacts/architecture.md#Feature-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Desired-Emotional-Response`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/4-3-audit-log-timeline.md`
- `_bmad-output/implementation-artifacts/4-2-correction-learning-signals.md`
- `_bmad-output/implementation-artifacts/4-1-explanation-and-action-provenance.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Stories 4.1–4.3 used as trust-surface continuity sources.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 4.4 as the coherent trust-recovery journey story for Epic 4.
- Focused it on helping users recover confidently when Ernest is wrong.
- Kept troubleshooting-console behavior and settings-heavy flows out of scope.

### File List

- `_bmad-output/implementation-artifacts/4-4-trust-recovery-when-ernest-is-wrong.md`

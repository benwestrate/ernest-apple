# Story 6.5: Preserve trust through entitlement, upgrade, and plan-limit edge states

Status: ready-for-dev

## Story

As a user,
I want plan limits, upgrade states, and entitlement changes to remain understandable when something is partial, delayed, or fails,
so that I can trust Ernest’s commercial model without confusion or false promises.

## Acceptance Criteria

1. **Given** the user encounters free-tier limits, upgraded capabilities, or upgrade-related flows
   **When** entitlement information is partial, stale, delayed, unresolved, or fails
   **Then** the product presents explicit, calm, user-safe feedback
   **And** the user understands what is known, what is uncertain, and what they can do next.
2. **Given** the product can still safely present some plan information even when entitlement state is incomplete
   **When** the user continues the relevant flow
   **Then** the product preserves the useful parts of the experience
   **And** it does not overstate certainty about active or unlocked capability.
3. **Given** an upgrade-eligible or paid capability depends on entitlement state that cannot be confirmed fully
   **When** the relevant surface is shown
   **Then** the product distinguishes clearly between unavailable capability, unconfirmed entitlement, and plan-based restriction
   **And** it does not imply that a feature is unlocked when it may not be.
4. **Given** the user dismisses or exits a plan-limit or upgrade flow during an edge state
   **When** they continue elsewhere in the product
   **Then** the resulting state remains understandable and safe
   **And** the product does not leave behind misleading plan or unlock cues.
5. **Given** the product is used on iPhone and Mac
   **When** entitlement and upgrade edge states are shown
   **Then** both platforms preserve the same plan and trust model
   **And** each uses native interaction patterns appropriate to the device.
6. **Given** accessibility is required
   **When** entitlement edge-state messaging, prompts, and continuation controls are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
7. **Given** entitlement and upgrade state affect commercial and trust-sensitive product behavior
   **When** edge states are shown
   **Then** user-facing messaging remains grounded in approved entitlement logic and known system state
   **And** the implementation does not fabricate paid access, readiness, or plan confirmation.

## Tasks / Subtasks

- [ ] Audit and unify edge-state handling across Epic 6 surfaces (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Review plan visibility, limit enforcement, multi-account unlocking, and upgrade flow states for consistency.
  - [ ] Define clear distinctions among restricted, unlocked, unconfirmed, delayed, stale, partial, and safe-to-continue states.
  - [ ] Align behavior across iPhone and Mac.
- [ ] Preserve partial usefulness without false entitlement certainty (AC: 2, 3, 4, 7)
  - [ ] Ensure users can continue with clearly available functionality.
  - [ ] Prevent stale or unconfirmed entitlement from being presented as fully active.
  - [ ] Preserve understandable exit and return states.
- [ ] Standardize trust-safe entitlement messaging (AC: 1, 3, 5, 6)
  - [ ] Keep plan/upgrade edge-state copy explicit, calm, and user-safe.
  - [ ] Distinguish plan restriction, entitlement uncertainty, and technical failure clearly.
  - [ ] Preserve consistent accessibility semantics and focus behavior.
- [ ] Ground edge states in approved entitlement logic and current system state (AC: 7)
  - [ ] Ensure user-facing plan messages reflect actual known entitlement status.
  - [ ] Avoid optimistic UI assumptions that overstate unlocked access.
- [ ] Add tests for Epic 6 edge-state behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for partial-knowledge handling, restriction vs uncertainty distinction, and safe continuation behavior.
  - [ ] UI tests for representative entitlement/upgrade edge states on iPhone and Mac.
  - [ ] Accessibility checks for labels, hierarchy, prompts, and focus behavior.

## Dev Notes

### Story Intent

This story is the hardening and polish story for Epic 6. The core monetization and entitlement behaviors are already defined, but commercial trust is fragile if the product overstates what is unlocked, mislabels uncertainty, or leaves users unsure whether a plan limitation is intentional. This story should make the business model feel honest and dependable.

### Why This Story Is Warranted

Epic 6 introduces plan visibility, feature gating, multi-account unlocking, and upgrade prompting. These create subtle but important edge cases around stale entitlement state, deferred enforcement, upgrade uncertainty, and partially known unlock status. A dedicated polish story is warranted so the product never treats entitlement ambiguity as a casual UI issue.

### Relationship to Earlier Work

- Story 6.1 established free-vs-paid capability visibility.
- Story 6.2 established free-tier enforcement semantics.
- Story 6.3 established multi-account unlock behavior.
- Story 6.4 established the upgrade flow and value explanation.
- Story 6.5 should harden all of those surfaces and unify their edge-state behavior.

### Relevant Requirements

- PRD access/monetization requirements define free-tier limitations and paid unlocks. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- PRD business success and measurable outcomes tie upgrade demand to more agents, stronger AI, and richer workflows, which means commercial clarity is product-critical. [Source: _bmad-output/planning-artifacts/prd.md#Business-Success] [Source: _bmad-output/planning-artifacts/prd.md#Measurable-Outcomes]
- PRD reliability requirements require honest, recoverable behavior rather than silent harmful ambiguity. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- Architecture explicitly notes deferred subscription/entitlement enforcement path, making honest current-state UI especially important. [Source: _bmad-output/planning-artifacts/architecture.md#Additional-Requirements] [Source: _bmad-output/planning-artifacts/architecture.md#Infrastructure--Deployment]
- UX emphasizes trust, calm communication, and non-manipulative interaction. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]

### Architecture Compliance

- Do not create a separate entitlement-state engine outside existing domain/service boundaries; standardize behavior while preserving feature ownership. [Source: _bmad-output/planning-artifacts/architecture.md#Feature-Boundaries] [Source: _bmad-output/planning-artifacts/architecture.md#Structure-Patterns]
- Maintain feature-owned state and unidirectional flow for entitlement and upgrade edge-state handling. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Keep user-facing entitlement messages honest and technical/billing details separated into lower layers or future systems. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Ground plan-limit and upgrade state in approved entitlement logic and actual known system state. [Source: _bmad-output/planning-artifacts/architecture.md#Decision-Impact-Analysis]
- Avoid implying backend guarantee or post-purchase state confirmation that the current architecture does not yet support. [Source: _bmad-output/planning-artifacts/architecture.md#Additional-Requirements]

### UX Guardrails

- Users should feel informed, not manipulated. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals]
- Plan-limit and upgrade messages should remain calm, explicit, and trust-preserving. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- The product should avoid sales-heavy or deceptive unlock language. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns]
- Accessibility must preserve understandable messaging, labels, and keyboard/focus behavior where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Plan/entitlement edge-state behavior must remain consistent with earlier Epic 6 visibility and enforcement stories. [Source: _bmad-output/implementation-artifacts/6-1-free-vs-paid-capability-visibility.md] [Source: _bmad-output/implementation-artifacts/6-2-enforce-free-tier-capability-limits.md] [Source: _bmad-output/implementation-artifacts/6-3-unlock-multiple-accounts-through-upgrade.md] [Source: _bmad-output/implementation-artifacts/6-4-upgrade-flow-and-value-explanation.md]
- Users must still be able to continue with valid free-tier functionality when entitlement state is unclear for paid features. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- edge-state refinements across relevant settings, account-management, agents, and upgrade-prompt surfaces
- optional shared plan-limit/upgrade messaging primitives in `Core/SharedUI/` if genuinely cross-feature
- entitlement-state support in relevant domain/service layer
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for partial entitlement knowledge, restriction vs uncertainty distinction, and safe continuation/exit behavior. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for representative entitlement and upgrade edge states on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for labels, hierarchy, prompts, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring the UI never claims paid access or confirmation beyond what the underlying entitlement state supports. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Scope Boundaries / Anti-Drift

- Do not add new monetization features here.
- Do not collapse plan restriction and entitlement uncertainty into generic error states.
- Do not imply confirmed unlocks when entitlement state is stale or unresolved.
- Do not overcentralize all Epic 6 logic solely to standardize copy.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits`
- `_bmad-output/planning-artifacts/prd.md#Business-Success`
- `_bmad-output/planning-artifacts/prd.md#Measurable-Outcomes`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Additional-Requirements`
- `_bmad-output/planning-artifacts/architecture.md#Infrastructure--Deployment`
- `_bmad-output/planning-artifacts/architecture.md#Feature-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Structure-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Decision-Impact-Analysis`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/6-4-upgrade-flow-and-value-explanation.md`
- `_bmad-output/implementation-artifacts/6-3-unlock-multiple-accounts-through-upgrade.md`
- `_bmad-output/implementation-artifacts/6-2-enforce-free-tier-capability-limits.md`
- `_bmad-output/implementation-artifacts/6-1-free-vs-paid-capability-visibility.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Stories 6.1–6.4 used as Epic 6 continuity sources.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 6.5 as the Epic 6 hardening and entitlement edge-state story.
- Focused it on honest distinction between restriction, uncertainty, and known unlocked state.
- Kept it as polish/recovery scope rather than monetization-feature expansion.

### File List

- `_bmad-output/implementation-artifacts/6-5-entitlement-polish-recovery-and-edge-states.md`

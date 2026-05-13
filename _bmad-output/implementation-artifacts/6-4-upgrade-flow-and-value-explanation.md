# Story 6.4: Guide users through upgrade with clear value explanation

Status: ready-for-dev

## Story

As a user,
I want a clear and trustworthy upgrade flow,
so that I can understand why upgrading is useful and choose it without confusion or pressure.

## Acceptance Criteria

1. **Given** a user encounters a plan-gated capability or account limit
   **When** the product presents an upgrade path
   **Then** the flow explains the relevant value of upgrading in understandable terms
   **And** the user can see what they would gain.
2. **Given** the user enters the upgrade flow
   **When** the upgrade surface is shown
   **Then** the product presents the upgrade as an intentional, calm, trust-preserving experience
   **And** it does not rely on deceptive urgency or misleading capability claims.
3. **Given** a user does not want to upgrade immediately
   **When** they dismiss, defer, or leave the upgrade flow
   **Then** the product allows them to continue using their currently available capabilities safely
   **And** it does not leave them in an ambiguous state.
4. **Given** the user completes or resumes an upgrade-eligible path later
   **When** the product returns them to the relevant context
   **Then** the upgrade flow preserves continuity with the feature or limit that prompted it
   **And** the user can understand why they were shown the offer.
5. **Given** the product is used on iPhone and Mac
   **When** the upgrade flow and value explanation are shown
   **Then** both platforms preserve the same entitlement and trust model
   **And** each uses native interaction patterns appropriate to the device.
6. **Given** accessibility is required
   **When** upgrade messaging, actions, and dismissal paths are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
7. **Given** upgrade flow messaging affects commercial and trust-sensitive user decisions
   **When** the product presents upgrade reasons and plan outcomes
   **Then** the messaging remains grounded in approved entitlement boundaries
   **And** the implementation does not overpromise availability that the upgraded state does not actually provide.

## Tasks / Subtasks

- [ ] Build upgrade entry and value-explanation surfaces (AC: 1, 2, 4, 5, 6, 7)
  - [ ] Present upgrade entry points from plan-gated capability and account-limit contexts.
  - [ ] Explain relevant upgrade value based on the triggering context.
  - [ ] Preserve calm, native presentation on iPhone and Mac.
- [ ] Implement safe dismissal and continuation behavior (AC: 3, 4)
  - [ ] Allow users to leave or defer upgrade without ambiguity.
  - [ ] Preserve their safe return to currently available product functionality.
  - [ ] Maintain continuity with the original triggering context.
- [ ] Ground upgrade messaging in actual entitlement state (AC: 1, 2, 7)
  - [ ] Ensure upgrade reasons and unlock descriptions reflect real product rules.
  - [ ] Avoid overstating capability or implying guaranteed availability beyond supported plan semantics.
- [ ] Add tests for upgrade-flow behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for contextual value explanation, safe dismissal, and continuity behavior.
  - [ ] UI tests for upgrade entry and dismissal on iPhone and Mac.
  - [ ] Accessibility checks for labels, hierarchy, actions, and focus behavior.

## Dev Notes

### Story Intent

This story should make the upgrade decision feel honest and well-contextualized. The product should explain why upgrading matters in the moment the user encounters a real boundary, while preserving the product’s broader trust posture. The user should be able to say “not now” without feeling trapped or confused.

### Relationship to Earlier Work

- Story 6.1 established free-vs-paid capability visibility.
- Story 6.2 established free-tier enforcement semantics.
- Story 6.3 connected upgrade to multiple-account unlocking.
- Story 6.4 should create the actual user-facing upgrade journey and value explanation on top of those foundations.

### Relevant Requirements

- FR60: users can access paid capabilities for more advanced triage, more agents, more tools, or stronger AI options. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- FR62: users can upgrade when they want more complex workflow assistance. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- PRD business success emphasizes upgrade demand driven by more agents, more nuanced triage workflows, and stronger AI capabilities. [Source: _bmad-output/planning-artifacts/prd.md#Business-Success]
- PRD measurable outcomes explicitly tie paid conversion to demand for additional agents, more nuanced triage, and stronger AI. [Source: _bmad-output/planning-artifacts/prd.md#Measurable-Outcomes]
- Architecture notes that entitlement enforcement may be deferred operationally, so the upgrade flow must remain honest about current product-state rules and not imply unimplemented backend guarantees. [Source: _bmad-output/planning-artifacts/architecture.md#Additional-Requirements]

### Architecture Compliance

- Put upgrade UI in the most relevant plan/entitlement surfaces while keeping entitlement state and unlock semantics separate from ad hoc view-only assumptions. [Source: _bmad-output/planning-artifacts/architecture.md#Decision-Impact-Analysis] [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Maintain feature-owned state and safe continuation behavior for the flows that trigger upgrade prompts. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Keep user-facing upgrade copy friendly and truthful while technical/billing details remain in lower layers or future systems. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Because backend subscription enforcement is deferred, avoid coupling the UX to assumptions about live purchase infrastructure not yet guaranteed. [Source: _bmad-output/planning-artifacts/architecture.md#Additional-Requirements] [Source: _bmad-output/planning-artifacts/architecture.md#Infrastructure--Deployment]

### UX Guardrails

- Users should feel informed, not manipulated. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals]
- Advanced capability should be introduced intentionally and progressively. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns]
- The product should avoid pushy or sales-heavy patterns that undermine trust. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns]
- Dismissal and deferment should be calm and safe, not punished. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- Accessibility must preserve readable hierarchy, understandable labels, and keyboard/focus clarity where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Upgrade prompts must reflect actual plan-boundary logic already established in Epic 6 stories. [Source: _bmad-output/implementation-artifacts/6-1-free-vs-paid-capability-visibility.md] [Source: _bmad-output/implementation-artifacts/6-2-enforce-free-tier-capability-limits.md] [Source: _bmad-output/implementation-artifacts/6-3-unlock-multiple-accounts-through-upgrade.md]
- Dismissing an upgrade path must preserve normal product continuity and not break valid free-tier workflows. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- upgrade/value explanation UI in relevant settings, agents, account-management, or feature-blocked surfaces
- optional shared upgrade-prompt/value-card primitives in `Core/SharedUI/` if genuinely cross-feature
- entitlement-state support in relevant domain/service layer
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for contextual value explanation, safe dismissal, and honest entitlement-grounded messaging. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for upgrade entry, dismissal, and contextual return on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for labels, hierarchy, actions, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring the upgrade flow never claims unlocks the entitlement state or product rules cannot actually support. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Scope Boundaries / Anti-Drift

- Do not implement full billing backend or store-purchase plumbing here.
- Do not use manipulative conversion patterns.
- Do not leave users in ambiguous state if they decline or defer.
- Do not imply guaranteed post-upgrade capability beyond supported entitlement semantics.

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
- `_bmad-output/planning-artifacts/architecture.md#Decision-Impact-Analysis`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Infrastructure--Deployment`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/6-1-free-vs-paid-capability-visibility.md`
- `_bmad-output/implementation-artifacts/6-2-enforce-free-tier-capability-limits.md`
- `_bmad-output/implementation-artifacts/6-3-unlock-multiple-accounts-through-upgrade.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Stories 6.1–6.3 used as entitlement and upgrade continuity sources.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 6.4 for the upgrade flow and contextual value explanation.
- Focused it on honest, calm monetization UX rather than billing plumbing.
- Preserved safe dismissal and contextual return paths.

### File List

- `_bmad-output/implementation-artifacts/6-4-upgrade-flow-and-value-explanation.md`

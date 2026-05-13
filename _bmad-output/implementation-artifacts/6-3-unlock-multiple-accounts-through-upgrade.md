# Story 6.3: Unlock multiple email accounts through upgrade

Status: ready-for-dev

## Story

As a user,
I want upgrading to unlock support for multiple connected email accounts,
so that Ernest can become more useful across my full email workflow.

## Acceptance Criteria

1. **Given** a user is on the free tier with the single-account limit
   **When** they attempt to add another email account
   **Then** the product explains that multiple-account access requires an upgraded plan
   **And** the user can understand the boundary clearly.
2. **Given** a user becomes eligible for multiple-account access through upgrade
   **When** the entitlement state changes
   **Then** the product allows additional account connection within the upgraded plan rules
   **And** the user is not blocked by the old free-tier limit.
3. **Given** a user has upgraded access to multiple accounts
   **When** they add another account
   **Then** the product preserves the existing account-connection trust and security flows
   **And** the resulting multi-account behavior remains understandable.
4. **Given** a user is not upgraded or upgrade status cannot be confirmed
   **When** they attempt to exceed the free-tier account limit
   **Then** the product prevents the additional account connection
   **And** it does not create ambiguous partially added account state.
5. **Given** the product is used on iPhone and Mac
   **When** multi-account entitlement messaging and unlock behavior are shown
   **Then** both platforms preserve the same entitlement model
   **And** each uses native interaction patterns appropriate to the device.
6. **Given** accessibility is required
   **When** multi-account entitlement messaging, blocked states, and unlock states are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
7. **Given** multiple-account access is a plan-gated capability
   **When** the product renders or enforces that boundary
   **Then** the resulting state remains grounded in approved entitlement logic and trust boundaries
   **And** the implementation preserves honest upgrade semantics.

## Tasks / Subtasks

- [ ] Connect account-add flows to upgraded multi-account entitlement state (AC: 1, 2, 3, 4, 7)
  - [ ] Integrate account-add checks with the current plan/entitlement source of truth.
  - [ ] Lift the free-tier single-account block when the upgraded entitlement is available.
  - [ ] Prevent ambiguous partially added state when the entitlement does not allow another account.
- [ ] Build multi-account upgrade messaging in account-management flows (AC: 1, 4, 5, 6)
  - [ ] Explain why another account is blocked on free tier.
  - [ ] Make the upgraded multi-account value understandable without suggesting technical failure.
  - [ ] Preserve calm, native presentation on iPhone and Mac.
- [ ] Preserve secure account-connection semantics after upgrade (AC: 3, 7)
  - [ ] Reuse established provider-specific connection and credential-handling flows.
  - [ ] Ensure unlocked multi-account capability does not weaken account-security or trust boundaries.
- [ ] Add tests for multi-account upgrade unlocking behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for blocked vs unlocked add-account behavior and prevention of ambiguous partially added state.
  - [ ] UI tests for account-limit messaging and unlocked add-account flow on iPhone and Mac.
  - [ ] Accessibility checks for labels, blocked-state messaging, and focus behavior.

## Dev Notes

### Story Intent

This story should connect the monetization model directly to one of the product’s clearest practical unlocks: multiple connected email accounts. Users should be able to understand why they are blocked on the free tier, what changes when they upgrade, and how the unlocked behavior fits into the existing trust-sensitive account-connection flows.

### Relationship to Earlier Work

- Story 1.6 established free-tier single-account enforcement during onboarding.
- Story 6.1 established free-vs-paid capability visibility.
- Story 6.2 established free-tier capability enforcement semantics.
- Story 6.3 should specifically unlock multiple connected accounts when entitlement allows it.

### Relevant Requirements

- FR1: users can connect multiple email accounts to Ask Ernest. [Source: _bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management]
- FR63: users on the free tier can connect only one email account. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- FR60 and FR62 remain relevant because upgrade is the path to broader workflow capability. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- Architecture includes free vs paid feature gating and identifies entitlement expansion as a future path. [Source: _bmad-output/planning-artifacts/architecture.md#Technical-Constraints--Dependencies] [Source: _bmad-output/planning-artifacts/architecture.md#Infrastructure--Deployment]
- Existing account-connection stories already define the secure per-provider connection flows that this story must preserve. [Source: _bmad-output/implementation-artifacts/1-3-connect-an-imap-account-during-onboarding.md] [Source: _bmad-output/implementation-artifacts/1-4-connect-a-gmail-account-during-onboarding.md] [Source: _bmad-output/implementation-artifacts/1-5-connect-an-outlook-account-during-onboarding.md]

### Architecture Compliance

- Integrate entitlement checks into account-management flows without duplicating provider connection logic. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Preserve account-connection security boundaries including provider token handling and secure secret storage. [Source: _bmad-output/planning-artifacts/architecture.md#Authentication--Security]
- Keep entitlement state separate from UI-only assumptions and feature-owned state transitions. [Source: _bmad-output/planning-artifacts/architecture.md#Decision-Impact-Analysis] [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Since full backend entitlement enforcement is deferred, keep the UX honest about current in-product unlock semantics without implying unavailable billing guarantees. [Source: _bmad-output/planning-artifacts/architecture.md#Additional-Requirements]

### UX Guardrails

- Blocked multi-account messaging should explain a plan boundary, not mimic a technical failure. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- Users should feel informed and in control when they hit the free-tier account limit. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals]
- The upgraded value should be understandable and concrete. [Source: _bmad-output/planning-artifacts/prd.md#Business-Success]
- The UI should remain calm and Apple-native rather than aggressively sales-driven. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns]
- Accessibility must preserve understandable blocked/unlocked states, labels, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Unlocking multiple accounts must remain compatible with the unified internal mail domain model and multi-provider account handling architecture. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- The product must not create ambiguous partially added account state when entitlement blocks the action. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- Existing secure account-add flows should remain the implementation path rather than introducing a separate “premium-only” account connection mechanism. [Source: _bmad-output/implementation-artifacts/1-3-connect-an-imap-account-during-onboarding.md] [Source: _bmad-output/implementation-artifacts/1-4-connect-a-gmail-account-during-onboarding.md] [Source: _bmad-output/implementation-artifacts/1-5-connect-an-outlook-account-during-onboarding.md]

### Suggested File Targets

- account-limit enforcement updates in `Features/AccountManagement/` and/or onboarding/account-add surfaces as appropriate
- entitlement-state support in relevant domain/service layer
- reuse existing provider-specific connection flows rather than creating separate premium-only connection paths
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for blocked vs unlocked multi-account behavior and non-ambiguous failure paths. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for add-account blocked-state messaging and unlocked add-account flow on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for labels, blocked/unlocked messaging, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring a blocked free-tier attempt cannot silently create or partially persist an extra account. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Scope Boundaries / Anti-Drift

- Do not implement the full upgrade purchase flow here.
- Do not redesign the secure provider-specific account connection flows.
- Do not imply upgraded entitlement when it cannot be confirmed.
- Do not introduce plan-logic drift from the previously established free-tier single-account rule.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management`
- `_bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits`
- `_bmad-output/planning-artifacts/prd.md#Business-Success`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Technical-Constraints--Dependencies`
- `_bmad-output/planning-artifacts/architecture.md#Infrastructure--Deployment`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Authentication--Security`
- `_bmad-output/planning-artifacts/architecture.md#Decision-Impact-Analysis`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Additional-Requirements`
- `_bmad-output/planning-artifacts/architecture.md#Data-Architecture`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/1-3-connect-an-imap-account-during-onboarding.md`
- `_bmad-output/implementation-artifacts/1-4-connect-a-gmail-account-during-onboarding.md`
- `_bmad-output/implementation-artifacts/1-5-connect-an-outlook-account-during-onboarding.md`
- `_bmad-output/implementation-artifacts/1-6-enforce-free-tier-account-limits-during-account-setup.md`
- `_bmad-output/implementation-artifacts/6-2-enforce-free-tier-capability-limits.md`
- `_bmad-output/implementation-artifacts/6-1-free-vs-paid-capability-visibility.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 1.6 used as single-account-limit continuity source.
- Stories 6.1 and 6.2 used as entitlement-model continuity sources.
- Existing provider account-connect stories used as secure-flow continuity sources.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 6.3 for unlocking multiple-account access through upgrade.
- Preserved continuity with existing secure account-connect flows and the original free-tier single-account rule.
- Kept purchase flow and broader entitlement backend concerns out of scope for later stories.

### File List

- `_bmad-output/implementation-artifacts/6-3-unlock-multiple-accounts-through-upgrade.md`

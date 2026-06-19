# Story 1.6: Enforce free-tier account limits during account setup

Status: review

## Story

As a free-tier user,
I want clear limits on connected accounts,
so that I understand what is available before upgrading.

## Acceptance Criteria

1. **Given** a user is on the free tier
   **When** they have already connected one email account
   **Then** the app prevents connecting a second account on the free tier
   **And** the user is shown a clear explanation of the limit.
2. **Given** a free-tier user reaches the account limit
   **When** they try to add another account
   **Then** the app presents the upgrade path clearly
   **And** the user can cancel without losing their existing connected account.
3. **Given** a user has not yet reached the free-tier limit
   **When** they connect their first account
   **Then** onboarding continues normally
   **And** the user is not shown an upgrade interruption unnecessarily.
4. **Given** account limits are enforced
   **When** the app evaluates whether another account can be added
   **Then** the limit behavior is consistent across supported provider types
   **And** the user does not encounter ambiguous partially added account states.

## Tasks / Subtasks

- [x] Add account-limit evaluation to onboarding/account setup (AC: 1, 3, 4)
  - [x] Check current plan/account state before starting a new provider connection.
  - [x] Allow first-account setup on free tier without upgrade interruption.
  - [x] Keep enforcement consistent across Gmail, Outlook, and IMAP.
- [x] Add limit explanation and upgrade entry point (AC: 1, 2)
  - [x] Explain the single-account free-tier limit clearly.
  - [x] Present the upgrade path without pressure or loss of current account state.
  - [x] Allow cancellation back to the safe existing setup state.
- [x] Prevent partial second-account states (AC: 2, 4)
  - [x] Block provider authorization/credential entry before it can create an ambiguous account.
  - [x] Preserve existing connected account data.
- [x] Add tests for free-tier account limit enforcement (AC: 1, 2, 3, 4)
  - [x] Feature tests for first-account allowed, second-account blocked, upgrade entry, and cancel behavior.
  - [x] Tests for provider-independent enforcement.

## Dev Notes

### Story Intent

This story closes the account-setup loop for the free tier. It should make the one-account limit predictable during onboarding while leaving the deeper upgrade and entitlement experience to Epic 6.

### Relationship to Earlier Epic 1 Stories

Stories 1.3, 1.4, and 1.5 establish supported account connection paths. This story adds the shared account-limit gate that applies before those paths create a second connected account for free-tier users.

### Relevant Requirements

- FR63 requires free-tier users to connect only one email account. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- Epic 6 later expands paid multi-account behavior, but Epic 1 must prevent free-tier ambiguity during onboarding. [Source: _bmad-output/planning-artifacts/epics.md#Epic-6-Upgrade-to-Advanced-Capability-and-Expanded-Account-Access]
- Architecture maps account connection and onboarding to `Features/Onboarding` and `Features/AccountManagement`. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]

### Architecture Compliance

- Put shared account-limit evaluation in account management or entitlement-aware domain logic, not duplicated per provider UI. [Source: _bmad-output/planning-artifacts/architecture.md#Structure-Patterns]
- Keep the provider connection paths from creating partially connected accounts when blocked. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Use clear user-facing error/limit language separate from technical state. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- Limit messaging should feel clear and trustworthy, not punitive. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles]
- Users must be able to cancel without losing existing connected account state. [Source: _bmad-output/planning-artifacts/epics.md#Epic-1-Connect-Accounts-and-Reach-a-First-Useful-Inbox]
- Preserve accessibility for upgrade/cancel actions and limit explanations. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Suggested File Targets

- `Features/Onboarding/`
- `Features/AccountManagement/`
- `Features/Settings/` or entitlement-aware surfaces as needed
- account/entitlement tests

### Testing Requirements

- Add tests for first-account allowed and second-account blocked on free tier.
- Add tests that blocked provider flows do not create partial account state.
- Add UI/accessibility coverage for limit explanation, upgrade entry, and cancellation.

### Scope Boundaries / Anti-Drift

- Do not build the full Epic 6 upgrade flow here.
- Do not implement paid entitlement reconciliation here beyond the minimum needed to distinguish free-tier account setup.
- Do not duplicate provider-specific limit logic in Gmail, Outlook, and IMAP UI.

### References

- `_bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits`
- `_bmad-output/planning-artifacts/epics.md#Epic-1-Connect-Accounts-and-Reach-a-First-Useful-Inbox`
- `_bmad-output/planning-artifacts/epics.md#Epic-6-Upgrade-to-Advanced-Capability-and-Expanded-Account-Access`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/implementation-artifacts/6-3-unlock-multiple-accounts-through-upgrade.md`

## Dev Agent Record

### Agent Model Used

GPT-5

### Debug Log References

- Split from inline Epic 1 content in `_bmad-output/planning-artifacts/epics.md`.

### Completion Notes List

- Created Story 1.6 as a ready-for-dev implementation artifact.
- Scoped this to onboarding account-limit enforcement and left broader monetization flows to Epic 6.
- Added shared free-tier account-limit evaluation through `AccountConnectionLimitPolicy` and repository account counts.
- Gated Gmail, Outlook, and IMAP onboarding before new second-account provider work starts while preserving same-account reconnect behavior.
- Added focused tests proving second Gmail, Outlook, and IMAP account attempts are blocked before provider side effects; full iOS test suite passed with 71 tests.
- Added a blocked-limit onboarding view with clear free-tier limit copy, `View upgrade options`, `Keep current account`, and accessibility labeling; full iOS test suite passed with 72 tests.
- Added an OAuth partial-state regression test proving a different account returned during reconnect is blocked before additional secret storage or repository save; full iOS test suite passed with 73 tests.
- Added explicit provider-independent policy coverage for Gmail, Outlook, and IMAP allow/block decisions; full iOS test suite passed with 74 tests.
- Final iOS simulator and macOS unit-test regressions both passed with 74 tests.

### Change Log

- 2026-06-19: Implemented free-tier single-account enforcement during onboarding and moved story to review.

### File List

- `_bmad-output/implementation-artifacts/1-6-enforce-free-tier-account-limits-during-account-setup.md`
- `_bmad-output/implementation-artifacts/sprint-status.yaml`
- `Core/MailDomain/MailAccountRepository.swift`
- `Core/Persistence/SwiftDataMailAccountRepository.swift`
- `Features/Onboarding/GmailOnboardingFlow.swift`
- `Features/Onboarding/IMAPOnboardingFlow.swift`
- `Features/Onboarding/OnboardingEntryView.swift`
- `Tests/OnboardingTests/GmailOnboardingFlowTests.swift`
- `Tests/OnboardingTests/IMAPOnboardingFlowTests.swift`

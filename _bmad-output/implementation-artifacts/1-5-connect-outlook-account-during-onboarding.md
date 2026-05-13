# Story 1.5: Connect an Outlook account during onboarding

Status: ready-for-dev

## Story

As a new user,
I want to connect an Outlook account during onboarding,
so that Ask Ernest can access my Outlook email and begin setup.

## Acceptance Criteria

1. **Given** a new user is in onboarding
   **When** they choose to add an email account
   **Then** they can select Outlook as an account type
   **And** the flow clearly indicates that Microsoft authorization is required.
2. **Given** the user selects Outlook
   **When** they complete the Microsoft authorization flow successfully
   **Then** the Outlook account is connected to Ask Ernest
   **And** the app returns the user to onboarding in a confirmed connected state.
3. **Given** the user cancels or denies the Microsoft authorization flow
   **When** the app does not receive authorization
   **Then** the app shows an explicit, trust-preserving failure or cancellation state
   **And** the user can retry the Outlook connection flow.
4. **Given** the Outlook connection flow fails because of network or provider issues
   **When** authorization cannot complete successfully
   **Then** the app shows a clear retryable failure state
   **And** the user is not left in an ambiguous partially connected state.
5. **Given** Outlook account tokens are obtained during connection
   **When** the account is stored locally
   **Then** tokens are stored using the secure local secret-handling approach defined by the architecture
   **And** sensitive values are not exposed in normal UI or logs.
6. **Given** the Outlook account is connected successfully
   **When** onboarding continues
   **Then** the connected account is available for later setup steps
   **And** the flow remains independent of Gmail support.

## Tasks / Subtasks

- [ ] Add Outlook provider selection in onboarding (AC: 1)
  - [ ] Present Outlook as a supported account type.
  - [ ] Explain that Microsoft authorization is required.
- [ ] Integrate Outlook authorization flow (AC: 2, 3, 4)
  - [ ] Start the Microsoft authorization flow from onboarding.
  - [ ] Handle success, cancellation, denial, provider failure, and connectivity failure distinctly.
  - [ ] Prevent ambiguous partially connected account states.
- [ ] Store Outlook token/account state securely (AC: 5, 6)
  - [ ] Route tokens through secure local secret handling.
  - [ ] Create/update the provider-agnostic connected account record.
  - [ ] Return onboarding to a confirmed connected state.
- [ ] Add tests for Outlook onboarding behavior (AC: 1, 2, 3, 4, 5, 6)
  - [ ] Feature tests for success, cancellation, denial, and retryable failure.
  - [ ] Checks that tokens and raw provider errors are not exposed in user-facing surfaces.

## Dev Notes

### Story Intent

This story adds Outlook account connection through Microsoft authorization. It should parallel Gmail where appropriate while keeping provider-specific details isolated.

### Relationship to Earlier Epic 1 Stories

Story 1.4 establishes the OAuth-shaped onboarding pattern for Gmail. This story should follow the same user-facing trust model while keeping Outlook-specific implementation in the Outlook provider layer.

### Relevant Requirements

- FR3 requires Outlook account connection. [Source: _bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management]
- Architecture specifies OAuth-based account connection for Gmail and Outlook. [Source: _bmad-output/planning-artifacts/architecture.md#Authentication--Security]
- Provider-specific Outlook behavior belongs in isolated provider integration code. [Source: _bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure]

### Architecture Compliance

- Keep Outlook OAuth/provider API details out of onboarding UI. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Store tokens using secure local secret handling. [Source: _bmad-output/planning-artifacts/architecture.md#Authentication--Security]
- Translate provider failures into friendly, retryable states where possible. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- Make authorization requirements clear before launch. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles]
- Treat denial, cancellation, and provider failure as explicit recovery paths. [Source: _bmad-output/planning-artifacts/epics.md#UX-Design-Requirements]
- Preserve accessibility for selection, authorization result, and retry actions. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Suggested File Targets

- `Features/Onboarding/`
- `Features/AccountManagement/`
- `Core/ProviderSync/OutlookProvider/`
- `Core/SecurityEncryption/`
- related onboarding/account tests

### Testing Requirements

- Add feature tests for Outlook selection, authorization success, cancellation, denial, provider failure, and network failure.
- Add checks that token values and raw Microsoft error details are not exposed in normal UI or logs.
- Add UI/accessibility coverage for retryable failure states.

### Scope Boundaries / Anti-Drift

- Do not implement Gmail or IMAP behavior in this story.
- Do not implement Outlook mail sync beyond the connected-account handoff needed for onboarding.
- Do not expose raw Microsoft/provider errors to users.

### References

- `_bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management`
- `_bmad-output/planning-artifacts/architecture.md#Authentication--Security`
- `_bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles`
- `_bmad-output/implementation-artifacts/1-4-connect-gmail-account-during-onboarding.md`

## Dev Agent Record

### Agent Model Used

GPT-5

### Debug Log References

- Split from inline Epic 1 content in `_bmad-output/planning-artifacts/epics.md`.

### Completion Notes List

- Created Story 1.5 as a ready-for-dev implementation artifact.
- Kept the story focused on Outlook authorization and connected-account state.

### File List

- `_bmad-output/implementation-artifacts/1-5-connect-outlook-account-during-onboarding.md`

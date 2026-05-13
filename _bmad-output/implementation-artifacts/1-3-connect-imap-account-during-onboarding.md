# Story 1.3: Connect an IMAP account during onboarding

Status: ready-for-dev

## Story

As a new user,
I want to connect an IMAP email account during onboarding,
so that Ask Ernest can access my email and begin setup.

## Acceptance Criteria

1. **Given** a new user is in onboarding
   **When** they choose to add an email account
   **Then** they can select IMAP as an account type
   **And** the flow explains what connection details are required.
2. **Given** the user selects IMAP
   **When** they enter valid IMAP credentials and connection settings
   **Then** Ask Ernest connects the account successfully
   **And** the app returns the user to onboarding in a confirmed connected state.
3. **Given** the user enters invalid credentials or invalid server settings
   **When** the connection attempt fails
   **Then** the app shows a clear, trust-preserving error state
   **And** the user is told what to correct before retrying.
4. **Given** the network is unavailable or the IMAP server cannot be reached
   **When** the connection attempt fails for connectivity reasons
   **Then** the app shows an explicit retryable failure state
   **And** the user's entered values are preserved where safe and appropriate.
5. **Given** valid IMAP credentials are obtained during setup
   **When** the account is stored locally
   **Then** the credentials are stored using the secure local secret-handling approach defined by the architecture
   **And** sensitive values are not exposed in normal UI or logs.
6. **Given** the IMAP account is connected successfully
   **When** onboarding continues
   **Then** the connected account is available for subsequent setup steps
   **And** later stories can build on this without requiring Gmail or Outlook support first.

## Tasks / Subtasks

- [ ] Add IMAP provider selection in onboarding (AC: 1)
  - [ ] Present IMAP as a supported account type.
  - [ ] Explain required connection settings in user-safe language.
  - [ ] Keep the flow consistent with later Gmail and Outlook account selection.
- [ ] Build IMAP credential entry and validation flow (AC: 2, 3, 4)
  - [ ] Collect only the settings needed for initial connection.
  - [ ] Validate required fields before attempting connection.
  - [ ] Preserve entered values where safe after retryable failures.
- [ ] Integrate secure credential storage handoff (AC: 5)
  - [ ] Route credentials through the secure secret-handling layer.
  - [ ] Ensure sensitive values are not printed, logged, or shown after submission.
  - [ ] Store an account record suitable for later sync work.
- [ ] Return to onboarding with connected account state (AC: 2, 6)
  - [ ] Make successful IMAP connection visible in onboarding state.
  - [ ] Keep the state provider-agnostic for downstream setup steps.
- [ ] Add tests for IMAP onboarding behavior (AC: 1, 2, 3, 4, 5, 6)
  - [ ] Feature tests for validation, success, invalid credentials, and network failure paths.
  - [ ] Tests or checks that sensitive values are not exposed in UI-facing error messages.

## Dev Notes

### Story Intent

This story makes IMAP the first independently shippable account-connection path. It should prove the onboarding account connection shape while respecting the extra trust burden of direct credentials.

### Relevant Requirements

- FR4 requires users to connect IMAP accounts. [Source: _bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management]
- Architecture calls for direct IMAP credentials where required, with secrets handled through Apple Keychain plus local wrapping encryption. [Source: _bmad-output/planning-artifacts/architecture.md#Authentication--Security]
- Account connection and onboarding belong in `Features/Onboarding` and `Features/AccountManagement`; provider-specific IMAP logic belongs in the provider layer. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]

### Architecture Compliance

- Keep IMAP-specific connection logic isolated from onboarding UI state. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Store secrets through secure local secret handling. [Source: _bmad-output/planning-artifacts/architecture.md#Authentication--Security]
- Translate technical provider failures into friendly, retryable user-facing messages. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- The connection flow should build trust by being explicit about what information is needed and what failed. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles]
- Failure states should be calm, recoverable, and avoid raw technical detail. [Source: _bmad-output/planning-artifacts/epics.md#UX-Design-Requirements]
- Preserve accessibility for form labels, focus order, validation messages, and keyboard entry. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Suggested File Targets

- `Features/Onboarding/`
- `Features/AccountManagement/`
- `Core/ProviderSync/IMAPProvider/`
- `Core/SecurityEncryption/`
- related onboarding/account tests

### Testing Requirements

- Add feature tests for IMAP provider selection, validation, success, invalid settings, and retryable connectivity failure.
- Add secure-handling checks that credentials are not exposed in normal UI or logs.
- Add accessibility checks for credential form labels and error messaging.

### Scope Boundaries / Anti-Drift

- Do not implement Gmail or Outlook connection here.
- Do not implement full mail sync or triage population here beyond account availability for later stories.
- Do not expose provider error dumps to users.

### References

- `_bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management`
- `_bmad-output/planning-artifacts/architecture.md#Authentication--Security`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`

## Dev Agent Record

### Agent Model Used

GPT-5

### Debug Log References

- Split from inline Epic 1 content in `_bmad-output/planning-artifacts/epics.md`.

### Completion Notes List

- Created Story 1.3 as a ready-for-dev implementation artifact.
- Kept full sync and provider-normalization work out of scope except for the connected-account handoff.

### File List

- `_bmad-output/implementation-artifacts/1-3-connect-imap-account-during-onboarding.md`

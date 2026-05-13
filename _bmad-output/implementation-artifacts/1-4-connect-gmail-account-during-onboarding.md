# Story 1.4: Connect a Gmail account during onboarding

Status: ready-for-dev

## Story

As a new user,
I want to connect a Gmail account during onboarding,
so that Ask Ernest can access my Gmail and begin setup.

## Acceptance Criteria

1. **Given** a new user is in onboarding
   **When** they choose to add an email account
   **Then** they can select Gmail as an account type
   **And** the flow clearly indicates that Google authorization is required.
2. **Given** the user selects Gmail
   **When** they complete the Google authorization flow successfully
   **Then** the Gmail account is connected to Ask Ernest
   **And** the app returns the user to onboarding in a confirmed connected state.
3. **Given** the user cancels or denies the Google authorization flow
   **When** the app does not receive authorization
   **Then** the app shows an explicit, trust-preserving failure or cancellation state
   **And** the user can retry the Gmail connection flow.
4. **Given** the Gmail connection flow fails because of network or provider issues
   **When** authorization cannot complete successfully
   **Then** the app shows a clear retryable failure state
   **And** the user is not left in an ambiguous partially connected state.
5. **Given** Gmail account tokens are obtained during connection
   **When** the account is stored locally
   **Then** tokens are stored using the secure local secret-handling approach defined by the architecture
   **And** sensitive values are not exposed in normal UI or logs.
6. **Given** the Gmail account is connected successfully
   **When** onboarding continues
   **Then** the connected account is available for later setup steps
   **And** the flow remains independent of Outlook support.

## Tasks / Subtasks

- [ ] Add Gmail provider selection in onboarding (AC: 1)
  - [ ] Present Gmail as a supported account type.
  - [ ] Explain that Google authorization is required before leaving the app or opening the authorization surface.
- [ ] Integrate Gmail authorization flow (AC: 2, 3, 4)
  - [ ] Start the provider OAuth flow from onboarding.
  - [ ] Handle success, cancellation, denial, provider failure, and connectivity failure distinctly.
  - [ ] Avoid ambiguous partially connected states.
- [ ] Store Gmail token/account state securely (AC: 5, 6)
  - [ ] Route tokens through secure local secret handling.
  - [ ] Create/update the provider-agnostic connected account record.
  - [ ] Return onboarding to a confirmed connected state.
- [ ] Add tests for Gmail onboarding behavior (AC: 1, 2, 3, 4, 5, 6)
  - [ ] Feature tests for success, cancellation, denial, and retryable failure.
  - [ ] Checks that tokens and provider details are not exposed in user-facing messages or logs.

## Dev Notes

### Story Intent

This story adds Gmail account connection as an onboarding slice. It should use provider authorization while preserving the same trust posture and connected-account handoff established by the IMAP path.

### Relationship to Earlier Epic 1 Stories

Story 1.1 provides the app shell, Story 1.2 provides architecture boundaries, and Story 1.3 establishes the first account-connection flow shape. This story should reuse those patterns without coupling Gmail behavior to IMAP details.

### Relevant Requirements

- FR2 requires Gmail account connection. [Source: _bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management]
- Architecture specifies OAuth-based account connection for Gmail and Outlook. [Source: _bmad-output/planning-artifacts/architecture.md#Authentication--Security]
- Provider-specific Gmail behavior belongs in an isolated provider integration layer. [Source: _bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure]

### Architecture Compliance

- Keep Gmail OAuth/provider API details out of feature UI. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Store tokens using Apple Keychain plus local wrapping encryption patterns. [Source: _bmad-output/planning-artifacts/architecture.md#Authentication--Security]
- Translate provider and network failures into user-safe language. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- Make authorization expectations clear before the user begins. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles]
- Cancellation or denial should feel understandable, not like a broken setup. [Source: _bmad-output/planning-artifacts/epics.md#UX-Design-Requirements]
- Preserve accessible labels, focus order, and recovery actions. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Suggested File Targets

- `Features/Onboarding/`
- `Features/AccountManagement/`
- `Core/ProviderSync/GmailProvider/`
- `Core/SecurityEncryption/`
- related onboarding/account tests

### Testing Requirements

- Add feature tests for Gmail selection, authorization success, cancellation, denial, provider failure, and network failure.
- Add checks that token values are never shown or logged in normal paths.
- Add UI/accessibility coverage for authorization failure and retry affordances.

### Scope Boundaries / Anti-Drift

- Do not implement Outlook connection here.
- Do not implement Gmail mail sync beyond the connected-account handoff needed for onboarding.
- Do not expose raw Google errors to users.

### References

- `_bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management`
- `_bmad-output/planning-artifacts/architecture.md#Authentication--Security`
- `_bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles`
- `_bmad-output/implementation-artifacts/1-3-connect-imap-account-during-onboarding.md`

## Dev Agent Record

### Agent Model Used

GPT-5

### Debug Log References

- Split from inline Epic 1 content in `_bmad-output/planning-artifacts/epics.md`.

### Completion Notes List

- Created Story 1.4 as a ready-for-dev implementation artifact.
- Kept the story focused on Gmail authorization and connected-account state.

### File List

- `_bmad-output/implementation-artifacts/1-4-connect-gmail-account-during-onboarding.md`

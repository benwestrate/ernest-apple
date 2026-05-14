# Story 1.3: Connect an IMAP account during onboarding

Status: done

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

- [x] Add IMAP provider selection in onboarding (AC: 1)
  - [x] Present IMAP as a supported account type.
  - [x] Explain required connection settings in user-safe language.
  - [x] Keep the flow consistent with later Gmail and Outlook account selection.
- [x] Build IMAP credential entry and validation flow (AC: 2, 3, 4)
  - [x] Collect only the settings needed for initial connection.
  - [x] Validate required fields before attempting connection.
  - [x] Preserve entered values where safe after retryable failures.
- [x] Integrate secure credential storage handoff (AC: 5)
  - [x] Route credentials through the secure secret-handling layer.
  - [x] Ensure sensitive values are not printed, logged, or shown after submission.
  - [x] Store an account record suitable for later sync work.
- [x] Return to onboarding with connected account state (AC: 2, 6)
  - [x] Make successful IMAP connection visible in onboarding state.
  - [x] Keep the state provider-agnostic for downstream setup steps.
- [x] Add tests for IMAP onboarding behavior (AC: 1, 2, 3, 4, 5, 6)
  - [x] Feature tests for validation, success, invalid credentials, and network failure paths.
  - [x] Tests or checks that sensitive values are not exposed in UI-facing error messages.

### Review Findings

- [x] [Review][Patch] IMAP connection succeeds without contacting an IMAP server [Integrations/IMAPProvider/IMAPProviderBoundary.swift:7]
- [x] [Review][Patch] Connected account is not persisted for later onboarding steps [Apps/AskErnestApp/App/RootView.swift:81]
- [x] [Review][Patch] Secure storage omits the required local wrapping encryption [Core/SecurityEncryption/SecretValue.swift:41]
- [x] [Review][Patch] Account type list does not actually let the user select IMAP [Apps/AskErnestApp/App/RootView.swift:103]
- [x] [Review][Patch] Repository save failure can leave an orphaned stored secret [Features/Onboarding/IMAPOnboardingFlow.swift:95]
- [x] [Review][Patch] Unexpected connection failures are reported as account persistence failures [Features/Onboarding/IMAPOnboardingFlow.swift:102]
- [x] [Review][Patch] Text fields validate trimmed values but submit untrimmed values [Features/Onboarding/IMAPOnboardingFlow.swift:87]
- [x] [Review][Patch] Sanitized account IDs can collide for distinct email addresses [Integrations/IMAPProvider/IMAPProviderBoundary.swift:30]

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
- 2026-05-13 21:03 CDT: Started Story 1.3 via BMAD dev cycle automation.
- 2026-05-13 21:03 CDT: Confirmed RED for IMAP onboarding tests; build failed on missing onboarding connection models, secure secret store contract, and IMAP flow types.
- 2026-05-13 21:06 CDT: Confirmed GREEN for `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'platform=iOS Simulator,name=iPhone 17'` (23 tests passing).
- 2026-05-13 21:07 CDT: Confirmed Mac regression with `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnestMac -destination 'platform=macOS'` (23 tests passing).
- 2026-05-13 21:08 CDT: Reconfirmed iOS and Mac regression after syncing the visible IMAP form to the sanitized post-submit flow state (23 tests passing per scheme).
- 2026-05-13 22:23 CDT: Addressed BMAD review findings for real TLS IMAP authentication, SwiftData persistence, local wrapping encryption, async UI submit, transactional secret replacement, provider normalization, and durable secret-cleanup scheduling.
- 2026-05-13 22:23 CDT: Confirmed iOS regression with `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/AskErnestTestDD -quiet`.
- 2026-05-13 22:23 CDT: Confirmed Mac regression with `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnestMac -destination 'platform=macOS' -derivedDataPath /tmp/AskErnestMacTestDD -quiet`.
- 2026-05-14 00:09 CDT: Confirmed final iOS build/test, Mac test, and targeted onboarding suite after BMAD review hardening for real IMAP TLS authentication, provider-agnostic account configuration, durable secret cleanup, custom TLS ports, and async UI submission.
- 2026-05-14 00:09 CDT: Final BMAD review pass clean: Blind Hunter `No findings`, Edge Case Hunter `[]`, Acceptance Auditor `No findings`.

### Implementation Plan

- Add provider-agnostic account connection domain models so onboarding can request IMAP connection without depending on integration-layer types.
- Add onboarding selection/form state for IMAP, with Gmail and Outlook represented as later provider flows.
- Add a secure secret value and Keychain-backed secret store boundary so credentials are redacted and stored through the security layer.
- Add an IMAP provider connection service boundary for validated IMAP account handoff.
- Add onboarding tests covering selection, validation, success, invalid credentials, network failure, retry preservation, and secret redaction.

### Completion Notes List

- Created Story 1.3 as a ready-for-dev implementation artifact.
- Kept full sync and provider-normalization work out of scope except for the connected-account handoff.
- Task 1 complete: IMAP appears as a supported onboarding account type with required connection settings described in user-safe language alongside later Gmail and Outlook flows.
- Task 2 complete: IMAP onboarding flow validates required fields, handles success and failure states, and preserves only safe retry values after retryable failures.
- Task 3 complete: credentials pass through a redacted `SecretValue` and Keychain-backed secret store boundary before connected account persistence.
- Task 4 complete: successful IMAP connection updates onboarding state with a provider-agnostic connected account.
- Task 5 complete: added IMAP onboarding tests for provider selection, validation, success, invalid credentials, network failure, retry preservation, and sensitive-value redaction.
- Story ready for review: all tasks/subtasks complete, sprint status synchronized to `review`, and iOS/Mac regression passed.
- Review fixes complete: IMAP now performs TLS authentication before success, supports custom TLS ports while blocking cleartext port 143, persists provider-agnostic connected account configuration, stores wrapped secrets under replace-safe references, protects active secrets during cleanup, keeps onboarding UI in `Features/Onboarding`, and keeps provider technical failures mapped to user-safe retry states.
- Story done: implementation, tests, and BMAD review all passed.

### File List

- `_bmad-output/implementation-artifacts/1-3-connect-imap-account-during-onboarding.md`
- `_bmad-output/implementation-artifacts/sprint-status.yaml`
- `Apps/AskErnestApp/App/RootView.swift`
- `AskErnest.xcodeproj/project.pbxproj`
- `Core/MailDomain/MailAccountConnection.swift`
- `Core/MailDomain/MailIdentifiers.swift`
- `Core/MailDomain/MailProvider.swift`
- `Core/MailDomain/MailAccountRepository.swift`
- `Core/Persistence/AskErnestModelContainerFactory.swift`
- `Core/Persistence/PersistedMailAccount.swift`
- `Core/Persistence/PersistedSecretCleanupReference.swift`
- `Core/Persistence/SwiftDataMailAccountRepository.swift`
- `Core/Persistence/SwiftDataSecretCleanupScheduler.swift`
- `Core/SecurityEncryption/SecretCleanupQueue.swift`
- `Core/SecurityEncryption/SecretValue.swift`
- `Features/Onboarding/IMAPOnboardingFlow.swift`
- `Features/Onboarding/OnboardingAccountSelectionState.swift`
- `Features/Onboarding/OnboardingEntryView.swift`
- `Integrations/IMAPProvider/IMAPProviderBoundary.swift`
- `Tests/CoreTests/ArchitectureBoundaryTests.swift`
- `Tests/CoreTests/PersistenceFoundationTests.swift`
- `Tests/OnboardingTests/IMAPOnboardingFlowTests.swift`
- `project.yml`

### Change Log

- 2026-05-13: Started Story 1.3 and completed IMAP onboarding provider selection, validation, secure secret handoff, connected account state, and feature test coverage.
- 2026-05-14: Completed review hardening, final verification, and marked Story 1.3 done.

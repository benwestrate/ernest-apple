# Story 1.5: Connect an Outlook account during onboarding

Status: review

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

- [x] Add Outlook provider selection in onboarding (AC: 1)
  - [x] Present Outlook as a supported account type.
  - [x] Explain that Microsoft authorization is required.
- [x] Integrate Outlook authorization flow (AC: 2, 3, 4)
  - [x] Start the Microsoft authorization flow from onboarding.
  - [x] Handle success, cancellation, denial, provider failure, and connectivity failure distinctly.
  - [x] Prevent ambiguous partially connected account states.
- [x] Store Outlook token/account state securely (AC: 5, 6)
  - [x] Route tokens through secure local secret handling.
  - [x] Create/update the provider-agnostic connected account record.
  - [x] Return onboarding to a confirmed connected state.
- [x] Add tests for Outlook onboarding behavior (AC: 1, 2, 3, 4, 5, 6)
  - [x] Feature tests for success, cancellation, denial, and retryable failure.
  - [x] Checks that tokens and raw provider errors are not exposed in user-facing surfaces.

## Dev Notes

### Version 2 Deferral

Outlook account connection has been moved out of the current onboarding release and is hidden from the default account setup choices. The provider implementation remains compiled and tested so it can be re-enabled for v2 without rebuilding the integration from scratch.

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
- 2026-06-19 13:34 CDT: Red test run failed as expected on missing Outlook authorization types.
- 2026-06-19 13:41 CDT: Focused onboarding tests passed on iPhone 17 Pro simulator (23 tests).
- 2026-06-19 13:43 CDT: Full iOS regression suite passed with `-parallel-testing-enabled NO` (66 tests).
- 2026-06-19 13:44 CDT: macOS regression suite passed with `xcodebuild -project AskErnest.xcodeproj -scheme AskErnestMac -configuration Debug -parallel-testing-enabled NO test` (66 tests).
- 2026-06-19 13:54 CDT: Manually verified iOS Simulator onboarding UI: selected Outlook, confirmed Microsoft authorization copy, clicked Connect Outlook, and observed `Outlook authorization is not configured for this build.`
- 2026-06-19 13:54 CDT: Manually verified macOS onboarding UI: selected Outlook, confirmed Microsoft authorization copy, clicked Connect Outlook, and observed `Outlook authorization is not configured for this build.`
- 2026-06-19 14:12 CDT: Focused onboarding tests passed on iPhone 17 Pro simulator after Microsoft Graph scope/config hardening (25 tests).
- 2026-06-19 14:12 CDT: Full iOS regression suite passed with `-parallel-testing-enabled NO` (68 tests).
- 2026-06-19 14:12 CDT: macOS regression suite passed with `xcodebuild -project AskErnest.xcodeproj -scheme AskErnestMac -configuration Debug -parallel-testing-enabled NO test` (68 tests).
- 2026-06-19 14:13 CDT: Confirmed no `OUTLOOK_OAUTH_CLIENT_ID` is configured in the worktree or process environment; live Microsoft authorization requires a real Entra app registration client ID for `com.askernest.oauth.outlook:/oauth2redirect/microsoft`.
- 2026-06-19 14:14 CDT: Rebuilt and launched current iOS app on iPhone 17 Pro simulator; Computer Use selected Outlook and confirmed the missing-client-ID failure remains explicit.
- 2026-06-19 14:15 CDT: Re-launched current macOS app; Computer Use listed the running app but could not attach due bundle-id mismatch, so System Events accessibility selected Outlook and confirmed the missing-client-ID failure remains explicit.
- 2026-06-19 14:28 CDT: Focused onboarding tests passed after hiding Outlook from default account selection (25 tests).
- 2026-06-19 14:28 CDT: Full iOS regression suite passed with `-parallel-testing-enabled NO` after hiding Outlook (68 tests).
- 2026-06-19 14:29 CDT: macOS regression suite passed with `xcodebuild -project AskErnest.xcodeproj -scheme AskErnestMac -configuration Debug -parallel-testing-enabled NO test` after hiding Outlook (68 tests).
- 2026-06-19 14:31 CDT: Reinstalled and launched current iOS app on iPhone 17 Pro simulator; onboarding shows IMAP and Gmail only, with no Outlook setup button.
- 2026-06-19 14:31 CDT: Re-launched current macOS app; System Events accessibility reports two content buttons in onboarding, matching IMAP and Gmail only.

### Completion Notes List

- Created Story 1.5 as a ready-for-dev implementation artifact.
- Kept the story focused on Outlook authorization and connected-account state.
- Added Outlook as a selectable onboarding provider with Microsoft authorization copy and retry-accessible presentation.
- Implemented Outlook authorization service, OAuth configuration validation, Microsoft authorization session wiring, Graph user handoff, provider-agnostic connected account creation, and secure token routing through `SecureSecretStoring`.
- Reused the existing local connected-account persistence and deferred secret cleanup behavior so failed/cancelled flows do not leave partially connected accounts.
- Added tests for Outlook selection, configuration validation, success, cancellation, denial, provider/network retryable failures, missing scopes, and redaction of tokens/provider internals.
- Completed manual UI checks on iOS Simulator and macOS for the Outlook selection and local configuration-failure recovery path.
- Hardened Microsoft OAuth handling to request and validate fully-qualified Graph scopes, include requested scopes during token exchange, accept short Graph scope aliases in responses, and allow local runtime configuration via `OUTLOOK_OAUTH_*` environment variables.
- Live end-to-end Microsoft sign-in remains blocked until a Microsoft Entra app registration client ID is provided for the app's registered redirect URI.
- Rechecked iOS Simulator and macOS onboarding UI after hardening; both platforms still present Outlook authorization and fail clearly when the client ID is absent.
- Moved Outlook setup to v2 by removing it from the default onboarding account type list while keeping the underlying provider implementation dormant and tested.

### File List

- `Apps/AskErnestApp/App/RootView.swift`
- `AskErnest.xcodeproj/project.pbxproj`
- `Config/AskErnestInfo.plist`
- `Config/AskErnestMacInfo.plist`
- `Core/MailDomain/ProviderAuthorizationConnection.swift`
- `Features/Onboarding/GmailOnboardingFlow.swift`
- `Features/Onboarding/OnboardingAccountSelectionState.swift`
- `Features/Onboarding/OnboardingEntryView.swift`
- `Integrations/OutlookProvider/OutlookProviderBoundary.swift`
- `Tests/OnboardingTests/GmailOnboardingFlowTests.swift`
- `_bmad-output/implementation-artifacts/1-5-connect-outlook-account-during-onboarding.md`
- `_bmad-output/implementation-artifacts/sprint-status.yaml`
- `project.yml`

### Change Log

- 2026-06-19 13:44 CDT: Implemented Outlook onboarding authorization and secure connected-account handoff; story ready for review.
- 2026-06-19 14:13 CDT: Hardened Outlook OAuth scope/config behavior and re-ran iOS/macOS regression suites.
- 2026-06-19 14:15 CDT: Rechecked iOS/macOS Outlook onboarding UI on current build; live sign-in remains waiting on Microsoft client ID.
- 2026-06-19 14:31 CDT: Hid Outlook from onboarding for v2 deferral and re-ran iOS/macOS verification.

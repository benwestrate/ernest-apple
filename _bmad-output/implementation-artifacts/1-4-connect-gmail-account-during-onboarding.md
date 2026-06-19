# Story 1.4: Connect a Gmail account during onboarding

Status: review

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

- [x] Add Gmail provider selection in onboarding (AC: 1)
  - [x] Present Gmail as a supported account type.
  - [x] Explain that Google authorization is required before leaving the app or opening the authorization surface.
- [x] Integrate Gmail authorization flow (AC: 2, 3, 4)
  - [x] Start the provider OAuth flow from onboarding.
  - [x] Handle success, cancellation, denial, provider failure, and connectivity failure distinctly.
  - [x] Avoid ambiguous partially connected states.
- [x] Store Gmail token/account state securely (AC: 5, 6)
  - [x] Route tokens through secure local secret handling.
  - [x] Create/update the provider-agnostic connected account record.
  - [x] Return onboarding to a confirmed connected state.
- [x] Add tests for Gmail onboarding behavior (AC: 1, 2, 3, 4, 5, 6)
  - [x] Feature tests for success, cancellation, denial, and retryable failure.
  - [x] Checks that tokens and provider details are not exposed in user-facing messages or logs.

### Review Findings

- [ ] [Review][Decision] AC2 real OAuth success path depends on local ignored OAuth configuration — The checked-in build leaves `GMAIL_OAUTH_CLIENT_ID` empty in `project.yml`, so `GmailOAuthConfiguration.default` returns nil and the app can only show configuration-unavailable without local ignored overrides. A human Google sign-in/consent pass has now completed successfully with local ignored OAuth values and the dedicated test account `askernestapptest@gmail.com`; decide whether acceptance should require a committed non-secret OAuth client configuration path or explicitly document local credential setup as the acceptance condition.
- [ ] [Review][Patch] Project bundle identifiers diverge between XcodeGen source and generated project [project.yml:36]
- [ ] [Review][Patch] Gmail OAuth boundary lacks focused tests for callback parsing, token exchange, and userinfo failures [Integrations/GmailProvider/GmailProviderBoundary.swift:119]
- [ ] [Review][Patch] Deferred secret cleanup is recorded before durable scheduling succeeds [Features/Onboarding/GmailOnboardingFlow.swift:143]
- [ ] [Review][Patch] Newly stored Gmail token can be orphaned if persistence is interrupted before account save [Features/Onboarding/GmailOnboardingFlow.swift:69]
- [ ] [Review][Patch] Gmail userinfo accepts malformed or unverified identity fields [Integrations/GmailProvider/GmailProviderBoundary.swift:64]
- [ ] [Review][Patch] OAuth authorization session cancellation can miss a cancel-before-start race [Integrations/GmailProvider/GmailProviderBoundary.swift:194]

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
- `xcodegen generate`
- `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'id=F117AB9A-6445-48D1-86F5-5EBA8EEF2840' -only-testing:AskErnestTests/GmailOnboardingFlowTests`
- `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'id=F117AB9A-6445-48D1-86F5-5EBA8EEF2840'`
- `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnestMac -destination 'platform=macOS'`
- BMAD code review reruns found required fixes for OAuth `state`, retained/cancellable auth sessions, scope/refresh-token validation, Info.plist URL scheme configuration, OAuth callback/error classification, config validation, post-save secret cleanup ordering, and redacted debug descriptions.
- `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'id=F117AB9A-6445-48D1-86F5-5EBA8EEF2840'` (56 tests, passing after review fixes)
- `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'id=F117AB9A-6445-48D1-86F5-5EBA8EEF2840'` (56 tests, passing after iOS reachability fixes)
- `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnestMac -destination 'platform=macOS'` (56 tests, passing after iOS reachability fixes)
- Runtime verification: launched the iOS simulator app and selected Gmail; the Gmail authorization panel and Connect Gmail action are visible without scrolling after the layout fix. Computer Use's Simulator screenshot stream remained black, so `simctl` screenshots were used as visual evidence while Computer Use drove the simulator window.
- Runtime verification: launched `AskErnestMac.app`, selected Gmail, clicked Connect Gmail, and confirmed the expected non-retryable configuration message: "Google authorization is not configured for this build."
- Local OAuth verification: generated ignored local xcconfigs from the native Google client plist and clean-built both app targets with resolved Gmail OAuth client ID, redirect URI, and URL scheme values.
- Runtime verification: launched the iOS simulator app with the native Google client plist values, selected Gmail, clicked Connect Gmail, and confirmed the app opens the Google authorization web sheet instead of the configuration-unavailable error.
- Runtime verification: launched `AskErnestMac.app` with the native Google client plist values, selected Gmail, clicked Connect Gmail, and confirmed Safari opens the Google sign-in page for Ernest. Verification stopped before entering Google account credentials.
- Crash fix: moved the `ASWebAuthenticationSession` completion callback through a non-actor-isolated boundary before hopping back to `MainActor`, avoiding the Swift executor trap observed on SafariLaunchAgent's XPC callback queue after Google OAuth completion.
- `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnestMac -destination 'platform=macOS'` (56 tests, passing after OAuth callback executor fix)
- `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'id=F117AB9A-6445-48D1-86F5-5EBA8EEF2840'` (56 tests, passing after OAuth callback executor fix)
- Scope validation fix: accepted Google's canonical userinfo scope URLs (`https://www.googleapis.com/auth/userinfo.email`, `https://www.googleapis.com/auth/userinfo.profile`) as satisfying the app's `email` and `profile` requirements after real OAuth returned those values.
- `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnestMac -destination 'platform=macOS' -only-testing:AskErnestMacTests/GmailOnboardingFlowTests` (14 tests, passing after canonical Google scope fix)
- Runtime verification: launched `AskErnestMac.app` with local ignored Gmail OAuth xcconfig values, signed in as test user `askernestapptest@gmail.com`, completed Google's unverified-app and Gmail readonly consent screens, returned to Ask Ernest, and confirmed the app displayed "Gmail account connected."

### Completion Notes List

- Created Story 1.4 as a ready-for-dev implementation artifact.
- Kept the story focused on Gmail authorization and connected-account state.
- Added provider-agnostic OAuth authorization domain contracts and a Gmail onboarding flow that stores OAuth token material through secure secret storage before saving connected account records.
- Added configurable Gmail OAuth plumbing using `ASWebAuthenticationSession`, PKCE, Google token exchange, and userinfo lookup when `GmailOAuthClientID`, `GmailOAuthRedirectURI`, and `GmailOAuthRedirectScheme` are present.
- Added onboarding UI for Gmail authorization with clear Google authorization expectation, success state, retryable failure states, and no token exposure in user-facing messages.
- Added Gmail onboarding tests for selection, success, cancellation, denial, network/provider failure, secure token handling, provider account creation, and accessibility affordances.
- Addressed BMAD review findings around OAuth state validation, protocol error handling, cancellation cleanup, durable stale-secret cleanup, configuration validation, and sensitive debug redaction.
- Fixed iOS onboarding reachability by moving the selected provider's connection panel above the provider selector, wrapping the onboarding surface in an explicit scroll viewport/background, and using an inline phone navigation title to avoid duplicate large-title vertical overflow.
- Added local ignore coverage for Google OAuth credential artifacts so client plist/JSON and generated local xcconfigs do not get committed.
- Fixed real Google OAuth completion by normalizing canonical Google userinfo scopes to the app's required short-form profile/email scopes, with focused coverage for the successful authorization boundary.
- Completed a human Google sign-in and consent pass with the dedicated OAuth test account `askernestapptest@gmail.com`; the Mac app returned to onboarding in the confirmed connected state.

### Current Review Blocker

- Story remains in review while the remaining BMAD review findings are triaged. The fresh human Google sign-in/consent pass for AC2 completed successfully on Mac with local ignored OAuth configuration and the dedicated Google OAuth test account.

### File List

- `_bmad-output/implementation-artifacts/1-4-connect-gmail-account-during-onboarding.md`
- `.gitignore`
- `Apps/AskErnestApp/App/RootView.swift`
- `AskErnest.xcodeproj/project.pbxproj`
- `Config/AskErnestInfo.plist`
- `Config/AskErnestMacInfo.plist`
- `Core/MailDomain/MailAccountConnection.swift`
- `Core/MailDomain/ProviderAuthorizationConnection.swift`
- `Features/Onboarding/GmailOnboardingFlow.swift`
- `Features/Onboarding/OnboardingAccountSelectionState.swift`
- `Features/Onboarding/OnboardingEntryView.swift`
- `Integrations/GmailProvider/GmailProviderBoundary.swift`
- `Tests/OnboardingTests/GmailOnboardingFlowTests.swift`
- `project.yml`

### Change Log

- 2026-05-14: Implemented Gmail onboarding authorization flow, secure token persistence, provider-agnostic connected account handoff, and tests.

# Story 1.2: Establish a trustworthy local app foundation

Status: done

## Story

As a user,
I want Ask Ernest's local app foundation to protect my email data and behave consistently on iPhone and Mac,
so that I can trust the product before connecting accounts or relying on AI assistance.

## Acceptance Criteria

1. **Given** Ask Ernest is being prepared for first use on supported Apple devices
   **When** the project is initialized for v1
   **Then** the app foundation supports native iPhone and Mac targets
   **And** the app can preserve a consistent product identity and top-level behavior across both platforms.
2. **Given** future email, triage, and AI features will handle trust-sensitive user data
   **When** the initial structure is created
   **Then** feature UI, provider integrations, persistence, AI runtime, and audit/trust concerns have clear boundaries
   **And** provider-specific logic cannot be mixed directly into feature UI code.
3. **Given** the product has local-first privacy and trust requirements
   **When** the architecture foundation is established
   **Then** the persistence foundation is prepared for encrypted local mail storage in later stories
   **And** the structure preserves runtime-only decryption boundaries before real mail content is introduced.
4. **Given** the app must support both local and optional remote AI paths
   **When** the architecture foundation is established
   **Then** AI runtime concerns stay separate from provider sync and UI concerns
   **And** optional remote-AI orchestration cannot bypass the local-first trust boundary.

## Tasks / Subtasks

- [x] Establish project/module boundaries (AC: 1, 2)
  - [x] Create or align folders for app shell, features, core services, provider sync, persistence, AI runtime, audit/trust, and shared UI.
  - [x] Keep feature code dependent on core domain abstractions, not provider-specific implementations.
  - [x] Document any temporary deviations if the initial repo structure is still forming.
- [x] Prepare SwiftData and local persistence foundation (AC: 1, 3)
  - [x] Add the initial SwiftData model container setup where appropriate.
  - [x] Preserve a path for encrypted local mail storage and runtime-only decryption.
  - [x] Avoid storing real provider secrets or raw mail content outside the intended secure layers.
- [x] Prepare AI and provider boundary seams (AC: 2, 4)
  - [x] Define initial interfaces or placeholders for provider-normalized mail models.
  - [x] Keep AI runtime provider-agnostic.
  - [x] Preserve optional remote-AI orchestration as a later integration path.
- [x] Add architecture baseline tests or checks (AC: 1, 2, 3, 4)
  - [x] Add compile-level checks for target/module wiring.
  - [x] Add lightweight tests for domain/provider boundary assumptions where practical.

### Review Findings

- [x] [Review][Patch] Architecture boundaries were not enforced strongly enough while app, feature, core, and integration sources compile into the same app targets. Added source-scanning boundary tests that block feature and AI runtime code from referencing provider integration/payload types.
- [x] [Review][Patch] AI runtime directly referenced `ProviderMailPayload`. Removed provider payload acceptance from the AI runtime boundary and kept provider payload handling inside provider sync.
- [x] [Review][Patch] Production SwiftData wiring bypassed the persistence/security factory. Routed the app through `AskErnestModelContainerFactory.productionContainer` and added secure-policy factory coverage.
- [x] [Review][Patch] Encrypted persistence was naming-only. Added ciphertext validation and tests for empty encrypted payload rejection.
- [x] [Review][Patch] Invalid persisted provider raw values silently fell back to IMAP. Changed persisted provider decoding to fail closed instead of misclassifying records.
- [x] [Review][Patch] Normalized mail exposed provider-specific identity as domain fields. Converted normalized messages to canonical mail IDs with provider sync metadata and removed provider/provider-message fields from the domain model.
- [x] [Review][Patch] Remote AI authorization could be enabled by a message flag alone. Added request-scoped `RemoteAIUserConsent` checks.
- [x] [Review][Patch] Xcode user state could be committed. Ignored `xcuserdata/` and `*.xcuserstate`, and removed the generated user state from the intended commit.

## Dev Notes

### Story Intent

This story establishes the user-trust foundation that later email and AI features rely on. It belongs in Epic 1 because the first useful inbox cannot be implemented safely without native platform targets, persistence boundaries, provider isolation, and trust-sensitive storage structure.

### Relevant Requirements

- Architecture requires Swift, SwiftUI, SwiftData, a unified internal mail model, a full local cache, Apple Keychain secret handling, and feature-first modular organization. [Source: _bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions]
- The PRD requires encrypted stored email data, runtime-only decryption, local-first AI assistance, and clear local-vs-remote boundaries. [Source: _bmad-output/planning-artifacts/prd.md#Security] [Source: _bmad-output/planning-artifacts/prd.md#Technical-Architecture-Considerations]
- Architecture maps account connection/onboarding to `Features/Onboarding` and `Features/AccountManagement`, provider integrations to isolated provider layers, and secure storage to `Core/SecurityEncryption`. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]

### Architecture Compliance

- Use feature-first organization with shared core boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Structure-Patterns]
- Normalize provider-specific payloads at the boundary before they reach UI or AI runtime. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Exchange-Formats]
- Keep user-facing errors friendly and technical details separate in logs. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Use camelCase event names and internal property names, and PascalCase Swift file/type names. [Source: _bmad-output/planning-artifacts/architecture.md#Naming-Patterns]

### Suggested File Targets

- `Apps/AskErnestApp/`
- `Features/`
- `Core/MailDomain/`
- `Core/Persistence/`
- `Core/SecurityEncryption/`
- `Core/ProviderSync/`
- `Core/AIAgentRuntime/`
- `Core/AuditTrust/`

### Testing Requirements

- Add build verification for iPhone and Mac targets.
- Add tests or compile checks that feature code can depend on core abstractions.
- Add boundary tests for provider normalization once initial model stubs exist.

### Scope Boundaries / Anti-Drift

- Do not implement real provider sync, OAuth flows, IMAP connection, encryption internals, or AI categorization in this story.
- Do not allow provider-specific payloads into feature UI.
- Do not invent a backend-first architecture for v1 local behavior.

### References

- `_bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions`
- `_bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/prd.md#Security`
- `_bmad-output/planning-artifacts/prd.md#Technical-Architecture-Considerations`

## Dev Agent Record

### Agent Model Used

GPT-5

### Debug Log References

- Split from inline Epic 1 content in `_bmad-output/planning-artifacts/epics.md`.
- 2026-05-13 20:26 CDT: Confirmed RED for `Tests/CoreTests/ArchitectureBoundaryTests.swift`; build failed on missing boundary types.
- 2026-05-13 20:27 CDT: Confirmed GREEN for Task 1 with `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'platform=iOS Simulator,name=iPhone 17'` (8 tests passing).
- 2026-05-13 20:28 CDT: Confirmed RED for `Tests/CoreTests/PersistenceFoundationTests.swift`; build failed on missing SwiftData persistence types.
- 2026-05-13 20:29 CDT: Confirmed GREEN for Task 2 with `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'platform=iOS Simulator,name=iPhone 17'` (10 tests passing).
- 2026-05-13 20:30 CDT: Confirmed RED for `Tests/CoreTests/AIRuntimeBoundaryTests.swift`; build failed on missing AI runtime boundary guards.
- 2026-05-13 20:30 CDT: Confirmed GREEN for Task 3 with `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'platform=iOS Simulator,name=iPhone 17'` (12 tests passing).
- 2026-05-13 20:31 CDT: Confirmed RED for `Tests/CoreTests/ArchitectureModuleManifestTests.swift`; build failed on missing architecture module manifest.
- 2026-05-13 20:32 CDT: Confirmed GREEN for Task 4 with `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnest -destination 'platform=iOS Simulator,name=iPhone 17'` (13 tests passing).
- 2026-05-13 20:32 CDT: Confirmed Mac target wiring with `xcodebuild test -project AskErnest.xcodeproj -scheme AskErnestMac -destination 'platform=macOS'` (13 tests passing).
- 2026-05-13 20:33 CDT: Final regression passed for `AskErnest` iOS scheme (13 tests) and `AskErnestMac` macOS scheme (13 tests).
- 2026-05-13 20:42 CDT: Addressed code review findings for provider isolation, AI runtime coupling, persistence factory wiring, ciphertext validation, provider decoding, remote-AI consent, and Xcode user state hygiene.
- 2026-05-13 20:42 CDT: Final post-review regression passed for `AskErnest` iOS scheme (17 tests) and `AskErnestMac` macOS scheme (17 tests).

### Implementation Plan

- Establish app target source boundaries through `project.yml` for `Apps`, `Features`, `Core`, and `Integrations`.
- Add initial core contracts for `MailDomain`, `ProviderSync`, `AIAgentRuntime`, and `AuditTrust`.
- Add onboarding feature dependencies that accept core contracts only, preserving provider isolation for future account connection stories.
- Add SwiftData schema and app-scene model container setup for encrypted mail metadata, account metadata, and trust audit records.
- Keep persisted mail payload fields encrypted and encode runtime-only decryption as a policy object.
- Add local AI runtime and optional remote-AI orchestration policy guards so provider payloads and direct provider access cannot cross into AI runtime.
- Add architecture module manifest and boundary markers for security/encryption, shared UI, and provider integration folders.

### Completion Notes List

- Created Story 1.2 as a ready-for-dev implementation artifact.
- Updated Story 1.2 through approved Correct Course proposal to frame the foundation work around user trust, privacy, and cross-platform consistency.
- Task 1 complete: aligned target source folders, added provider-normalization and AI-runtime boundary contracts, and added compile-level boundary tests.
- Task 2 complete: added SwiftData model container setup, encrypted mail record models, audit event persistence, and privacy policy tests proving no raw mail content or provider secrets are part of the persistence foundation.
- Task 3 complete: added local AI runtime boundary checks and remote-AI opt-in/proxy policy tests.
- Task 4 complete: added architecture manifest checks and verified both iOS and Mac test schemes.
- Story ready for review: all tasks/subtasks complete, sprint status synchronized to `review`, and final iOS/Mac regression passed.
- Review complete: patched all actionable review findings, strengthened boundary checks, and reconfirmed both iOS and Mac schemes.

### File List

- `_bmad-output/implementation-artifacts/1-2-establish-local-app-architecture-foundation.md`
- `_bmad-output/implementation-artifacts/sprint-status.yaml`
- `.gitignore`
- `AskErnest.xcodeproj/project.pbxproj`
- `AskErnest.xcodeproj/project.xcworkspace/contents.xcworkspacedata`
- `Apps/AskErnestApp/App/AskErnestApp.swift`
- `Core/AIAgentRuntime/AIAgentRuntimeInput.swift`
- `Core/AIAgentRuntime/LocalAIRuntimeBoundary.swift`
- `Core/AIAgentRuntime/RemoteAIOrchestrationPolicy.swift`
- `Core/Architecture/ArchitectureModuleManifest.swift`
- `Core/AuditTrust/AuditTrustRecorder.swift`
- `Core/AuditTrust/TrustMetadata.swift`
- `Core/MailDomain/EncryptedMailContent.swift`
- `Core/MailDomain/MailAccountRepository.swift`
- `Core/MailDomain/MailIdentifiers.swift`
- `Core/MailDomain/MailMessageSnapshot.swift`
- `Core/MailDomain/MailProvider.swift`
- `Core/Persistence/AskErnestModelContainerFactory.swift`
- `Core/Persistence/PersistedAuditEvent.swift`
- `Core/Persistence/PersistedMailAccount.swift`
- `Core/Persistence/PersistedMailMessageRecord.swift`
- `Core/Persistence/PersistencePrivacyPolicy.swift`
- `Core/ProviderSync/ProviderMailNormalizer.swift`
- `Core/ProviderSync/ProviderMailPayload.swift`
- `Core/SecurityEncryption/SecureStorageBoundary.swift`
- `Core/SharedUI/SharedUIBoundary.swift`
- `Features/Onboarding/OnboardingFeatureDependencies.swift`
- `Integrations/GmailProvider/GmailProviderBoundary.swift`
- `Integrations/IMAPProvider/IMAPProviderBoundary.swift`
- `Integrations/OutlookProvider/OutlookProviderBoundary.swift`
- `Tests/CoreTests/ArchitectureBoundaryTests.swift`
- `Tests/CoreTests/ArchitectureModuleManifestTests.swift`
- `Tests/CoreTests/AIRuntimeBoundaryTests.swift`
- `Tests/CoreTests/FileManagerSourceScanning.swift`
- `Tests/CoreTests/PersistenceFoundationTests.swift`
- `project.yml`

### Change Log

- 2026-05-13: Started Story 1.2 and completed Task 1 project/module boundary baseline.
- 2026-05-13: Completed Task 2 SwiftData and local encrypted persistence foundation.
- 2026-05-13: Completed Task 3 AI/provider boundary seams.
- 2026-05-13: Completed Task 4 architecture baseline tests and moved story to review.
- 2026-05-13: Addressed review findings and moved Story 1.2 to done.

# Story 1.2: Establish a trustworthy local app foundation

Status: ready-for-dev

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

- [ ] Establish project/module boundaries (AC: 1, 2)
  - [ ] Create or align folders for app shell, features, core services, provider sync, persistence, AI runtime, audit/trust, and shared UI.
  - [ ] Keep feature code dependent on core domain abstractions, not provider-specific implementations.
  - [ ] Document any temporary deviations if the initial repo structure is still forming.
- [ ] Prepare SwiftData and local persistence foundation (AC: 1, 3)
  - [ ] Add the initial SwiftData model container setup where appropriate.
  - [ ] Preserve a path for encrypted local mail storage and runtime-only decryption.
  - [ ] Avoid storing real provider secrets or raw mail content outside the intended secure layers.
- [ ] Prepare AI and provider boundary seams (AC: 2, 4)
  - [ ] Define initial interfaces or placeholders for provider-normalized mail models.
  - [ ] Keep AI runtime provider-agnostic.
  - [ ] Preserve optional remote-AI orchestration as a later integration path.
- [ ] Add architecture baseline tests or checks (AC: 1, 2, 3, 4)
  - [ ] Add compile-level checks for target/module wiring.
  - [ ] Add lightweight tests for domain/provider boundary assumptions where practical.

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

### Completion Notes List

- Created Story 1.2 as a ready-for-dev implementation artifact.
- Updated Story 1.2 through approved Correct Course proposal to frame the foundation work around user trust, privacy, and cross-platform consistency.

### File List

- `_bmad-output/implementation-artifacts/1-2-establish-local-app-architecture-foundation.md`

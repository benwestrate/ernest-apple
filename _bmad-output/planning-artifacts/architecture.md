---
stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8]
lastStep: 8
status: 'complete'
completedAt: '2026-05-07'
inputDocuments:
  - "_bmad-output/planning-artifacts/prd.md"
  - "_bmad-output/planning-artifacts/ux-design-specification.md"
  - "_bmad-output/planning-artifacts/product-brief-ios.md"
  - "_bmad-output/planning-artifacts/product-brief-ios-distillate.md"
  - "_bmad-output/planning-artifacts/locked-assets/ask-ernest-v1-locked-ux-direction.jpg"
workflowType: 'architecture'
project_name: 'ios'
user_name: 'Ben'
date: '2026-04-30'
---

# Architecture Decision Document

_This document builds collaboratively through step-by-step discovery. Sections are appended as we work through each architectural decision together._

## Project Context Analysis

### Requirements Overview

**Functional Requirements:**  
Ask Ernest requires a full native email-client architecture that supports multi-account inbox access across Gmail, Outlook, and IMAP; unified cross-account views; category-driven triage; AI-assisted drafting; bounded agent workflows; correction-driven learning; and subscription-gated capability expansion. Architecturally, this implies a client-centric application with strong local domain modeling, mailbox abstraction across providers, agent orchestration boundaries, and durable state management for triage, correction, and audit flows.

**Non-Functional Requirements:**  
The architecture is heavily shaped by privacy, security, performance, reliability, and accessibility requirements. Email must remain encrypted at rest and be decrypted only at runtime within the client. Remote AI must be explicitly opt-in. New email should appear within 20 seconds under normal conditions, with categorization within 2–3 seconds after local availability. The system must avoid silent harmful failure, resist prompt-injection risks, and preserve strong accessibility support across iPhone and Mac.

**Scale & Complexity:**  
This is a high-complexity greenfield product.

- Primary domain: native Apple email client with AI triage and agent orchestration
- Complexity level: high
- Estimated architectural components: 8–12 major subsystems

### Technical Constraints & Dependencies

- Native Apple implementation for iPhone and Mac
- Distinct platform layouts with shared information architecture
- Local-first AI execution with optional remote-model routing
- Multi-provider email integration across Gmail, Outlook, and IMAP
- Just-in-time permission model for notifications, calendar, contacts, files, and photos
- Offline-capable local experience for synced mail and local intelligence
- Free vs paid feature gating, including single-account limit on free tier
- Locked v1 UX direction establishes the canonical interaction model for dashboard, category detail, email detail, onboarding, and Mac triage layout

### Cross-Cutting Concerns Identified

- Encryption and runtime decryption boundaries
- Sync pipeline design and provider abstraction
- On-device model availability and fallback behavior
- Agent execution permissions and action safety
- Audit log architecture for AI actions and user-directed operations
- Correction-loop learning and preference adaptation
- Explainability surfaces for “why this is here”
- State consistency across iPhone and Mac
- Trust-preserving failure handling
- Subscription enforcement and capability gating

## Starter Template Evaluation

### Primary Technology Domain

**Native Apple app** with local AI, multi-account email integration, and a minimal backend.

### Starter Options Considered

Because Ask Ernest is explicitly **fully native in Swift / SwiftUI**, traditional “starter template” evaluation is less about web frameworks and more about choosing the right Apple-native foundation.

The architectural base should favor:
- **Swift + SwiftUI**
- **Apple-native on-device models**
- **SwiftData** for local persistence
- **minimal backend**
- **provider OAuth flows** for Gmail / Outlook
- **direct IMAP credentials** where required

For this kind of product, the strongest “starter” is effectively a **clean native Xcode application foundation** rather than an external opinionated full-stack boilerplate.

### Selected Starter: Native SwiftUI App Foundation

**Rationale for Selection:**
- Ask Ernest is Apple-first and should feel deeply native on both iPhone and Mac.
- SwiftUI is the right UI foundation for maintaining shared mental models across platforms while still allowing platform-specific layouts.
- Apple-native on-device AI is a better architectural match than embedding a broad hybrid local runtime at the start.
- SwiftData aligns with the greenfield nature of the product and the desire for modern, lower-friction native persistence.
- A minimal backend reduces privacy surface area and supports the product’s trust and local-first positioning.

**Initialization Command:**
Use the standard Xcode native app project setup with:
- Swift
- SwiftUI
- SwiftData enabled
- multi-platform Apple target strategy as appropriate for iPhone + Mac

### Architectural Decisions Provided by Starter

**Language & Runtime:**
- Swift as the primary language
- SwiftUI as the UI framework
- Apple-native app runtime model

**Persistence:**
- SwiftData as the primary local persistence layer for v1

**AI Foundation:**
- Apple-native on-device model integration first
- optional remote-model routing added above the local AI layer rather than replacing it

**Authentication & Account Connection:**
- OAuth-based account connection for Gmail and Outlook
- direct credential / protocol flows for IMAP where needed

**Backend Posture:**
- minimal backend approach
- backend should exist only where necessary for account linkage, subscription/business logic, or services that cannot be performed locally

**Code Organization:**
- native modular application architecture
- strong separation between:
  - UI
  - domain logic
  - provider integrations
  - local persistence
  - AI orchestration
  - audit / trust systems

**Development Experience:**
- first-class Apple tooling
- native preview and debugging workflow
- lower architectural impedance with the chosen UX direction

**Note:** Project initialization should begin from a clean native SwiftUI application foundation rather than a generic cross-platform or web-oriented starter.

## Core Architectural Decisions

### Decision Priority Analysis

**Critical Decisions (Block Implementation):**
- Native Apple app foundation using **Swift + SwiftUI**
- **Apple-native on-device models** as the primary local AI layer
- **SwiftData** as the primary persistence layer
- **Minimal backend** posture
- **Unified internal mail model** across Gmail, Outlook, and IMAP
- **Full local cache** of synced mail
- **Apple Keychain** as the primary secure secret store
- **Keychain + local wrapping encryption** for provider tokens and account secrets
- **Backend-mediated proxy** for remote AI requests
- **On-device-first agents** with optional backend-assisted execution for remote AI tasks
- **Local-first synced audit log**
- **GraphQL** as the backend API style
- **Standard Apple background task APIs** for sync/processing
- **Apple-native logging/metrics** first for observability

**Important Decisions (Shape Architecture):**
- Database-only encrypted local storage for v1 rather than file/blob split
- Remote AI backend limited to orchestration in v1
- Subscription / entitlement enforcement deferred to v2
- Distinct native layouts for iPhone and Mac with shared information architecture

**Deferred Decisions (Post-MVP):**
- richer entitlement/backend business logic
- broader backend service surface
- more advanced remote execution patterns
- any shift away from database-only local storage if scale demands it

### Data Architecture

- **Persistence layer:** SwiftData
- **Storage strategy:** encrypted app database only for v1
- **Canonical internal model:** unified mail domain model across Gmail, Outlook, and IMAP
- **Caching strategy:** full local cache of synced mail
- **Key rationale:** stronger offline behavior, better local AI context, simpler product mental model

### Authentication & Security

- **Account connection:** OAuth for Gmail and Outlook; direct IMAP credentials where needed
- **Secrets handling:** Apple Keychain plus local wrapping encryption
- **Key management:** Apple Keychain as primary secure storage mechanism
- **Encryption posture:** local encrypted-at-rest architecture with runtime decryption in client only
- **Trust boundary:** no send/delete without explicit permission; remote AI requires explicit opt-in

### API & Communication Patterns

- **Backend API style:** GraphQL
- **Backend role in v1:** remote AI orchestration only
- **Remote AI access pattern:** backend-mediated proxy rather than direct client-to-provider calls
- **Audit posture:** local-first audit records, then synced outward
- **Rationale:** preserves product trust model, centralizes remote-AI governance, supports policy enforcement later

### Frontend / Client Architecture

- **UI stack:** SwiftUI
- **Platform strategy:** distinct native iPhone and Mac layouts
- **Agent execution:** on-device first, optional backend-assisted execution for remote AI tasks
- **Background behavior:** standard Apple background task APIs
- **State model implication:** strong local domain/state architecture with cross-surface consistency

### Infrastructure & Deployment

- **Backend posture:** minimal backend
- **Observability:** Apple-native logging and metrics first
- **Future expansion path:** add subscription/entitlement enforcement in v2
- **Operational philosophy:** keep server surface area as small as possible unless a capability cannot be performed safely or effectively on-device

### Decision Impact Analysis

**Implementation Sequence:**
1. Create native SwiftUI app foundation
2. Define unified internal mail domain model
3. Implement secure local persistence and key handling
4. Implement provider integrations and sync pipeline
5. Implement local-first triage and agent runtime
6. Add GraphQL backend for remote AI orchestration
7. Add synced local-first audit pipeline
8. Layer monetization/entitlements later

**Cross-Component Dependencies:**
- Unified mail model drives sync, triage, audit, and UI consistency
- Full local cache directly affects persistence, encryption, and background sync design
- Remote AI proxy design affects agent runtime, trust boundaries, and audit architecture
- Keychain + wrapping affects auth, provider sessions, and secure local operations
- Local-first audit affects state reconciliation and backend sync semantics

## Implementation Patterns & Consistency Rules

### Pattern Categories Defined

**Critical Conflict Points Identified:**  
The highest-risk conflict areas for AI agents on Ask Ernest are naming, feature organization, model translation boundaries, error handling, event/log structure, loading-state behavior, and local-vs-remote workflow handling.

### Naming Patterns

**Database Naming Conventions:**
- Use **camelCase** for local persistence schema names and fields
- Keep model/property naming aligned between Swift types and persistence definitions where practical
- Provider-specific raw field names must not leak into internal persisted model naming

**API Naming Conventions:**
- Use standard GraphQL conventions and response structure
- Normalize external/provider/backend payloads into internal domain models at the boundary
- Internal app/domain/API-facing model properties should use **camelCase**

**Code Naming Conventions:**
- Use **PascalCase** for Swift file names and type names
  - Example: `InboxDashboardView.swift`
  - Example: `MailSyncService.swift`
- Use **camelCase** for properties, methods, variables, event names, and function parameters
- Use naming that reflects the unified internal model rather than provider-specific terminology

### Structure Patterns

**Project Organization:**
- Organize code primarily **by feature**
- Each feature should own its views, view models/state, domain adapters, and nearby tests where practical
- Shared code should exist only when genuinely cross-feature

**File Structure Patterns:**
- Keep tests **co-located near the feature** they validate
- Keep provider adapters separate from unified internal domain models
- Keep remote AI orchestration boundaries separate from local AI/runtime logic
- Keep audit/logging infrastructure separate from UI concerns

### Format Patterns

**API Response Formats:**
- Use **standard GraphQL response shape**
- Perform normalization/mapping in the client/domain boundary
- Do not invent custom response wrappers unless a strong later need emerges

**Data Exchange Formats:**
- Internal application data uses **camelCase**
- Provider-specific raw payloads are translated at ingress boundaries
- Canonical internal objects should remain provider-agnostic wherever possible

### Communication Patterns

**Event System Patterns:**
- Use **structured logs/events** with **camelCase dot notation**
  - Example: `mail.syncCompleted`
  - Example: `agent.reclassificationApplied`
  - Example: `remoteAI.requestFailed`
- Event naming should reflect domain intent, not UI wording
- Event payloads should be structured, minimal, and safe for logging

**State Management Patterns:**
- Use **unidirectional data flow**
- State should be **feature-owned**
- Avoid ad hoc shared mutable state
- Cross-feature coordination should happen through clearly defined boundaries/services rather than hidden shared state

### Process Patterns

**Error Handling Patterns:**
- Show **user-safe, friendly error messages** in UI
- Capture **structured technical error details** in logs separately
- Keep provider/backend/internal errors translated into trust-preserving user language
- Never expose raw provider or model errors directly to users unless intentionally sanitized

**Loading State Patterns:**
- Use **skeleton states** for first-load content
- Use **inline progress/status** for refresh or update states
- Avoid **blocking spinners or modals** unless absolutely necessary
- Loading behavior should preserve calm and continuity rather than interrupt flow

### Enforcement Guidelines

**All AI Agents MUST:**
- use camelCase for internal fields, data, and code symbols
- use PascalCase for Swift file/type names
- organize code by feature first
- normalize provider-specific payloads at the boundary
- preserve standard GraphQL response handling
- use structured domain event names in camelCase dot notation
- keep user-facing errors friendly and technical logs separate
- prefer skeletons/inline loading states over blocking spinners

**Pattern Enforcement:**
- Architecture and code review should reject provider-specific leakage into the unified internal model
- New features should be added into the established feature-based structure
- Logging, error handling, and loading behavior should be checked against these conventions before merge

### Pattern Examples

**Good Examples:**
- `ForYouFeature/ForYouListView.swift`
- `mail.syncCompleted`
- `remoteAI.requestFailed`
- internal model field: `receivedAt`
- translated provider payload mapped into `mailThread`, `mailMessage`, `categoryAssignment`

**Anti-Patterns:**
- mixing snake_case and camelCase in internal models
- naming files by technical layer only instead of by feature
- exposing raw provider payloads directly to UI
- creating custom GraphQL wrapper conventions unnecessarily
- using blocking spinners for normal refresh behavior
- leaking raw backend/provider error text into user-facing UI

## Project Structure & Boundaries

### Complete Project Directory Structure

```text
ask-ernest-client/
├── README.md
├── AskErnest.xcworkspace
├── Apps/
│   └── AskErnestApp/
│       ├── AskErnestApp.swift
│       ├── App/
│       │   ├── AppEntry/
│       │   ├── Navigation/
│       │   ├── DependencyAssembly/
│       │   └── Environment/
│       ├── Resources/
│       └── Config/
├── Features/
│   ├── TriageDashboard/
│   ├── CategoryDetail/
│   ├── EmailDetail/
│   ├── Search/
│   ├── Compose/
│   ├── Onboarding/
│   ├── Agents/
│   ├── Settings/
│   ├── AuditHistory/
│   └── AccountManagement/
├── Core/
│   ├── SecurityEncryption/
│   ├── MailDomain/
│   ├── ProviderSync/
│   ├── AIAgentRuntime/
│   ├── AuditTrust/
│   ├── Networking/
│   ├── Persistence/
│   ├── LoggingObservability/
│   └── SharedUI/
├── Integrations/
│   ├── GmailProvider/
│   ├── OutlookProvider/
│   ├── IMAPProvider/
│   ├── LocalModelHarness/
│   ├── RemoteAIProxyClient/
│   ├── CalendarIntegration/
│   └── ContactsIntegration/
├── Tests/
│   ├── FeatureTests/
│   ├── CoreTests/
│   ├── IntegrationTests/
│   └── UITests/
└── Scripts/
    ├── Build/
    ├── Lint/
    └── DevTools/
```

### Architectural Boundaries

**App Boundary**
- Single Apple client repository/workspace
- Backend is a separate service/repository
- Prefer a **single multiplatform Apple app target** where feasible, supported by shared feature/core modules

**Feature Boundaries**
- Organize product code by feature first
- Features own UI, feature state, and feature-specific orchestration
- Features depend on shared core modules, not on provider-specific integrations directly

**Core Shared Boundaries**
- **SecurityEncryption**
  - foundational dependency
  - all secret storage, wrapping, and encryption logic lives here
  - no other module may bypass it with custom encryption behavior
- **MailDomain**
  - owns canonical internal mail storage models
  - includes account, mailbox/folder mapping, thread, message, attachment, sync state, and mail persistence representation
  - does **not** own categorization or AI-derived interpretation
- **ProviderSync**
  - only layer allowed to know Gmail / Outlook / IMAP provider-specific details
  - translates provider payloads into unified internal mail models
- **AIAgentRuntime**
  - provider-agnostic
  - operates only on unified internal models
  - pluggable to different AI harnesses behind a stable internal contract
  - owns categorization, agent assignment, summaries, drafting assistance, task extraction, follow-up interpretation, and learning behavior
- **AuditTrust**
  - records both user-triggered and AI-triggered actions
  - owns audit/event trust surfaces and explainability-supporting records

### Requirements to Structure Mapping

**Feature / FR Mapping**
- Triage dashboard, grouped categories, and first-view prioritization → `Features/TriageDashboard`
- Category drill-in and correction flows → `Features/CategoryDetail`
- Email reading and reply actions → `Features/EmailDetail`
- Account connection and onboarding → `Features/Onboarding`, `Features/AccountManagement`
- Agent configuration and lifecycle → `Features/Agents`
- Search and filters → `Features/Search`
- Settings, AI mode controls, permissions, and preferences → `Features/Settings`
- Audit log user experiences → `Features/AuditHistory`

**Cross-Cutting Concerns**
- Encryption, key handling, wrapped credentials → `Core/SecurityEncryption`
- Unified mail model and local cache → `Core/MailDomain`, `Core/Persistence`
- Provider-specific sync logic → `Core/ProviderSync` + `Integrations/*Provider`
- AI orchestration and harness abstraction → `Core/AIAgentRuntime`, `Integrations/LocalModelHarness`, `Integrations/RemoteAIProxyClient`
- Audit/event capture and trust reasoning → `Core/AuditTrust`
- Structured logs and metrics → `Core/LoggingObservability`

### Integration Points

**Internal Communication**
- Features talk to core modules through stable protocols/interfaces
- Provider-specific integration must flow through ProviderSync
- AI features must consume only unified internal models
- AuditTrust receives action/event records from both feature and AI/runtime flows

**External Integrations**
- Gmail OAuth + mail APIs
- Outlook OAuth + mail APIs
- IMAP connectivity
- Calendar integration
- Contacts integration
- Remote AI backend proxy
- local Apple-native model runtime

**Data Flow**
1. Provider integrations fetch/sync raw external mail
2. ProviderSync translates raw payloads into unified MailDomain models
3. Persistence stores encrypted local canonical mail data
4. AIAgentRuntime consumes canonical mail models
5. Feature modules render and act on domain/runtime outputs
6. AuditTrust records user and AI events
7. Remote AI requests, when used, flow through proxy integration and back into the same internal model path

### File Organization Patterns

**Configuration Files**
- App config inside app target config directory
- shared build/lint/dev tooling inside `Scripts/`
- backend config intentionally excluded from this client repository

**Source Organization**
- Feature-first top-level organization
- shared core modules for stable business/infra boundaries
- provider-specific integrations isolated from product features

**Test Organization**
- feature-focused tests
- core module tests
- integration tests for provider translation and AI runtime boundaries
- UI tests for trust-sensitive flows

**Asset Organization**
- app-owned resources stay in app target
- shared visual primitives in `Core/SharedUI`
- feature-specific assets co-located where practical

### Development Workflow Integration

**Development Structure**
- Multiplatform app target uses shared modules by default
- features can evolve independently so long as contracts remain stable
- backend orchestration can evolve separately without collapsing the client structure

**Build Structure**
- core modules compile as reusable boundaries
- feature modules remain thin over domain/core integrations
- provider-specific code remains isolated for maintainability and testability

**Deployment Structure**
- client can ship independently of backend changes when interfaces remain compatible
- backend-mediated remote AI remains optional, preserving local-first posture
- architecture supports later addition of entitlement/subscription backend logic without restructuring the entire client

## Architecture Validation Results

### Coherence Validation ✅

**Decision Compatibility:**  
The architecture is internally coherent. SwiftUI, SwiftData, Apple-native local AI, Keychain-based secret handling, feature-first modularity, unified mail storage models, provider isolation, and a minimal GraphQL backend for remote AI orchestration all work together without obvious conflict.

**Pattern Consistency:**  
Implementation patterns support the architectural decisions. Naming, feature-first structure, provider-boundary translation, standard GraphQL response handling, feature-owned state, structured event naming, and trust-safe error handling all align with the client-first architecture.

**Structure Alignment:**  
The project structure supports the architecture cleanly. Shared core boundaries separate security, mail storage, provider sync, AI runtime, and audit/trust concerns in a way that should reduce implementation drift.

### Requirements Coverage Validation ✅

**Functional Requirements Coverage:**  
All major FR areas are architecturally supported:
- account and inbox management
- local-first triage
- AI drafting and categorization
- bounded agents
- correction and learning loops
- auditability and explainability
- notifications
- access limits and monetization boundaries

**Non-Functional Requirements Coverage:**  
The architecture addresses the major NFRs:
- encrypted local persistence
- runtime-only decryption
- remote AI opt-in
- offline-capable local-first behavior
- trust-preserving error handling
- performance support through full local cache and background categorization
- accessibility alignment through native Apple foundations

### Implementation Readiness Validation ✅

**Decision Completeness:**  
Implementation-blocking decisions are now documented, including local storage posture, provider abstraction, AI harness abstraction, GraphQL backend shape, audit semantics, and background scheduling strategy.

**Structure Completeness:**  
The client repository structure and module boundaries are sufficiently specific to guide implementation.

**Pattern Completeness:**  
Consistency rules are strong enough to prevent AI-agent drift in naming, structure, translation boundaries, loading behavior, logging, and error handling.

### Gap Analysis Results

**Resolved Important Gap:**  
The earlier mismatch between generic PRD category naming and the locked UX direction should be resolved by treating the **locked UX direction and UX specification as canonical v1 category truth**.

**Resolved Minor Gaps:**
- GraphQL schema shape specified
- local audit sync semantics specified
- AI harness abstraction interface specified
- background sync scheduling policy specified

### Architecture Readiness Assessment

**Overall Status:** READY FOR IMPLEMENTATION PLANNING  
**Confidence Level:** High

**Key Strengths:**
- strong alignment with product trust model
- clean Apple-native technical direction
- clear separation between provider sync, mail storage, AI runtime, and audit/trust
- local-first architecture with a minimal backend
- structure and patterns suitable for consistent AI-agent implementation

**Areas for Future Enhancement:**
- formalize concrete GraphQL schema definitions
- define exact audit event payload schema
- define exact AI harness protocol signatures
- define detailed background scheduling heuristics per account/activity level

### Implementation Handoff

**AI Agent Guidelines:**
- Treat the locked UX direction as canonical for v1 interface structure
- Keep provider-specific logic isolated to ProviderSync and integrations
- Keep AI runtime provider-agnostic
- Route all trust-sensitive storage and secret handling through SecurityEncryption
- Preserve local-first behavior unless explicitly crossing the remote-AI proxy boundary
- Treat audit events as local-first append-only immutable records

**First Implementation Priority:**
Initialize the native SwiftUI multiplatform client foundation with shared core boundaries, secure local persistence, and the unified internal mail storage model.

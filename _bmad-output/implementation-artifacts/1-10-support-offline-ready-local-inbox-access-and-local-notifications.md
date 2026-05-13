# Story 1.10: Support offline-ready local inbox access and local notifications

Status: ready-for-dev

## Story

As a user,
I want previously synced email and important local alerts to keep working offline where possible,
so that Ask Ernest remains useful when connectivity changes.

## Acceptance Criteria

1. **Given** a user has previously synced email locally
   **When** the device is offline
   **Then** the user can still access previously available local inbox content
   **And** the product remains useful without requiring immediate connectivity.
2. **Given** the device is offline or remote services are unavailable
   **When** a feature depends on connectivity or remote processing
   **Then** the app communicates that limitation clearly
   **And** the user is not misled about what can still be done locally.
3. **Given** Ask Ernest identifies important email from locally available data
   **When** notification conditions are met on-device
   **Then** the app can generate local important-email notifications
   **And** the notification behavior does not depend on push notification infrastructure in v1.
4. **Given** connectivity returns after an offline period
   **When** the app resumes normal operation
   **Then** the user can continue from the locally available state without losing trust
   **And** later sync behavior can build on this story without changing the core offline expectation.
5. **Given** offline support is part of a trust-sensitive product experience
   **When** offline states occur
   **Then** the app presents calm, explicit status feedback
   **And** failure states remain recoverable and understandable.

## Tasks / Subtasks

- [ ] Support previously synced local inbox access while offline (AC: 1, 4)
  - [ ] Render available cached mail/category data without requiring immediate connectivity.
  - [ ] Preserve the user's current inbox orientation through offline and reconnect transitions.
- [ ] Add clear local-vs-remote availability messaging (AC: 2, 5)
  - [ ] Identify features that require connectivity or remote processing.
  - [ ] Present calm offline/limited-state messaging without raw technical errors.
  - [ ] Avoid implying unavailable remote features can run locally.
- [ ] Add local important-email notification path (AC: 3)
  - [ ] Use local notifications for important email where importance can be determined on-device.
  - [ ] Keep notification permission handling explicit and user-controlled.
  - [ ] Avoid push-notification dependency for v1.
- [ ] Add tests for offline and notification behavior (AC: 1, 2, 3, 4, 5)
  - [ ] Feature tests for cached content access, unavailable remote paths, reconnect state, and local notification eligibility.
  - [ ] UI/accessibility checks for offline status messaging.

## Dev Notes

### Story Intent

This story makes the first inbox trustworthy when connectivity changes. It should establish the v1 expectation that previously available local data remains useful, remote limitations are clear, and important-email alerts can be local where on-device information is sufficient.

### Relationship to Earlier Epic 1 Stories

Stories 1.8 and 1.9 create the first useful inbox on iPhone and Mac. This story hardens those first-use inbox surfaces for offline and local-notification behavior.

### Relevant Requirements

- FR54 requires local notifications for important email when importance can be determined on-device. [Source: _bmad-output/planning-artifacts/prd.md#Notifications--Cross-Platform-Experience]
- FR58 requires continued use of core local capabilities when offline with previously available data. [Source: _bmad-output/planning-artifacts/prd.md#Notifications--Cross-Platform-Experience]
- PRD states v1 should use local notifications rather than push notifications. [Source: _bmad-output/planning-artifacts/prd.md#Notification-Strategy]
- Architecture requires a full local cache of synced mail and local-first behavior. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]

### Architecture Compliance

- Use local cached canonical mail data for offline rendering. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Keep local and remote AI capability boundaries explicit. [Source: _bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions]
- Use standard Apple background task and notification APIs where appropriate. [Source: _bmad-output/planning-artifacts/epics.md#Additional-Requirements]
- Keep user-facing offline errors friendly and actionable. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- Offline states should preserve trust by explaining what still works and what does not. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles]
- Prefer inline status and calm feedback over blocking modals for normal offline/refresh behavior. [Source: _bmad-output/planning-artifacts/epics.md#Additional-Requirements]
- Preserve accessibility for offline banners, notification permission prompts, and status updates. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Suggested File Targets

- `Core/Persistence/`
- `Core/MailDomain/`
- `Core/LoggingObservability/`
- platform notification integration under app/core service boundaries
- `Features/TriageDashboard/` offline state integration
- related offline/notification tests

### Testing Requirements

- Add tests for cached inbox rendering while offline.
- Add tests for user-facing local-vs-remote limitation messaging.
- Add tests for local notification eligibility and no push dependency in v1 path.
- Add accessibility checks for offline status surfaces.

### Scope Boundaries / Anti-Drift

- Do not implement push notification infrastructure in this story.
- Do not implement full sync conflict resolution or remote AI fallback here.
- Do not imply remote-only features are available offline.

### References

- `_bmad-output/planning-artifacts/prd.md#Offline-Mode`
- `_bmad-output/planning-artifacts/prd.md#Notification-Strategy`
- `_bmad-output/planning-artifacts/prd.md#Notifications--Cross-Platform-Experience`
- `_bmad-output/planning-artifacts/architecture.md#Data-Architecture`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles`
- `_bmad-output/implementation-artifacts/2-6-triage-polish-offline-and-edge-states.md`

## Dev Agent Record

### Agent Model Used

GPT-5

### Debug Log References

- Split from inline Epic 1 content in `_bmad-output/planning-artifacts/epics.md`.

### Completion Notes List

- Created Story 1.10 as a ready-for-dev implementation artifact.
- Scoped this to offline-ready local inbox access and v1 local notifications.

### File List

- `_bmad-output/implementation-artifacts/1-10-support-offline-ready-local-inbox-access-and-local-notifications.md`

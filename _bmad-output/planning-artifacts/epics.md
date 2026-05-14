---
stepsCompleted:
  - "step-01-requirements-extracted"
  - "step-02-epics-approved"
  - "step-03-stories-created"
inputDocuments:
  - "_bmad-output/planning-artifacts/prd.md"
  - "_bmad-output/planning-artifacts/architecture.md"
  - "_bmad-output/planning-artifacts/ux-design-specification.md"
  - "_bmad-output/planning-artifacts/locked-assets/ask-ernest-v1-locked-ux-direction.jpg"
---

# ios - Epic Breakdown

## Overview

This document provides the complete epic and story breakdown for ios, decomposing the requirements from the PRD, UX Design if it exists, and Architecture requirements into implementable stories.

Epic 1 through Epic 6 have been decomposed into ready-for-dev implementation artifacts under `_bmad-output/implementation-artifacts/`. The master epic sections below link each story summary to its canonical ready-for-dev story file rather than duplicating the full story body inline.

## Requirements Inventory

### Functional Requirements

FR1: Users can connect multiple email accounts to Ask Ernest.
FR2: Users can connect Gmail accounts to Ask Ernest.
FR3: Users can connect Outlook accounts to Ask Ernest.
FR4: Users can connect IMAP accounts to Ask Ernest.
FR5: Users can view a unified cross-account inbox.
FR6: Users can view email within Ask Ernest as a full email client.
FR7: Users can compose and reply to email from within Ask Ernest.
FR8: Users can attach files to outgoing email.
FR9: Users can attach photos to outgoing email.
FR10: Users can view email organized into clear high-level sections for triage.
FR11: Users can see which email needs attention now.
FR12: Users can see which email is waiting on others.
FR13: Users can see which email needs a reply.
FR14: Users can see which email is informational only.
FR15: Users can have important email surfaced prominently.
FR16: Users can have lower-priority email grouped into separate categories.
FR17: Users can have email categorized into logical buckets.
FR18: Users can receive AI-assisted inbox prioritization.
FR19: Users can receive AI-assisted follow-up suggestions.
FR20: Users can receive AI-extracted tasks from email.
FR21: Users can have email auto-triaged into categories.
FR22: Users can receive AI-assisted draft replies for email.
FR23: Users can use Ask Ernest with local-first AI assistance.
FR24: Users can choose whether external AI models are allowed for their account or workflow.
FR25: Users can set AI processing preferences such as Local Only, Ask Every Time, or Remote Allowed.
FR26: Users can control which models are used for specific agent rules or workflows.
FR27: Users can access stronger remote AI capabilities as an optional premium capability.
FR28: Users can understand when an AI capability depends on remote processing.
FR29: Users can use predefined agent templates for common categories of email.
FR30: Users can customize predefined agents.
FR31: Users can create custom agents for specific categories of email.
FR32: Users can define what actions an agent is allowed to take for a category of email.
FR33: Users can configure agents to categorize or tag email.
FR34: Users can configure agents to draft replies.
FR35: Users can configure agents to extract tasks.
FR36: Users can configure agents to suggest calendar actions.
FR37: Users can configure agents to create reminders.
FR38: Users can configure agents to move email between sections or categories.
FR39: Users can configure agents to prepare summaries.
FR40: Users can configure agents to call approved external tools.
FR41: Users can review and correct miscategorized email.
FR42: Users can tell Ernest how similar email should be categorized in the future.
FR43: Users can teach Ernest their preferences through corrective actions.
FR44: Users can rely on Ask Ernest never sending email without explicit permission.
FR45: Users can rely on Ask Ernest never fully deleting email without explicit permission.
FR46: Users can review an audit log of AI actions, changes, and user-directed operations.
FR47: Users can see what action was taken, when it occurred, and what agent, model, or rule was responsible.
FR48: Users can understand and recover from AI mistakes without losing trust in the product.
FR49: Users can connect calendar integrations to Ask Ernest.
FR50: Users can allow Ask Ernest to use calendar access for calendar-related assistance.
FR51: Users can allow Ask Ernest to use contact information for contact-aware assistance.
FR52: Users can use external tools approved by the product and enabled by the user.
FR53: Users can use Notion or similar external knowledge tools if enabled in future supported integrations.
FR54: Users can receive local notifications for important email when importance can be determined on-device.
FR55: Users can use Ask Ernest on iPhone.
FR56: Users can use Ask Ernest on Mac.
FR57: Users can experience continuity between mobile and desktop usage.
FR58: Users can continue using core local capabilities when offline with previously available data.
FR59: Users can use a free tier of Ask Ernest with limited AI and agent capabilities.
FR60: Users can access paid capabilities for more advanced triage, more agents, more tools, or stronger AI options.
FR61: Users can use a limited number of agents and tools on the free tier.
FR62: Users can upgrade when they want more complex workflow assistance.
FR63: Users on the free tier can connect only one email account.

### NonFunctional Requirements

NFR1: Newly available email should appear in Ask Ernest within 20 seconds of reaching the user’s inbox under normal operating conditions.
NFR2: Once new email is available locally, categorization should complete within 2 to 3 seconds under normal operating conditions.
NFR3: Performance must support a workflow where users can reach inbox clarity quickly without waiting on core triage behavior.
NFR4: All stored email data must remain encrypted at rest.
NFR5: Email data must only be decrypted at runtime within the client.
NFR6: External AI processing must never be enabled without explicit user opt-in.
NFR7: The system must minimize the risk of leaking personal information to unauthorized or malicious third parties.
NFR8: The product must help users identify potential scam or malicious emails.
NFR9: The system should defend against prompt injection attempts that could manipulate agent behavior or leak information.
NFR10: No email may be sent without the user’s express permission.
NFR11: The system must not leak personally identifiable or sensitive email information.
NFR12: The system must not transmit email information to malicious or unauthorized third parties.
NFR13: Email delivery into the client must remain timely enough that important messages are not surfaced too late to be useful.
NFR14: If categorization or AI assistance fails, the product should fail in a way that preserves user trust and recoverability rather than causing silent harmful behavior.
NFR15: The product should provide strong general accessibility support for users with visual disabilities.
NFR16: The product should provide strong general accessibility support for users with hearing disabilities.
NFR17: Accessibility should be treated as a first-class product quality attribute across the iPhone and Mac experience rather than a later enhancement.

### Additional Requirements

- Initialize implementation from a clean native SwiftUI app foundation with Swift, SwiftUI, and SwiftData enabled.
- Treat the project as a native Apple app for iPhone and Mac with distinct platform layouts and shared information architecture.
- Use Apple-native on-device model integration as the primary local AI layer.
- Use SwiftData as the primary local persistence layer.
- Maintain a minimal backend posture and use GraphQL as the backend API style for remote AI orchestration only.
- Implement a unified internal mail domain model across Gmail, Outlook, and IMAP.
- Support a full encrypted local cache of synced mail for offline behavior and local AI context.
- Store provider tokens and secrets using Apple Keychain plus local wrapping encryption.
- Preserve a trust boundary in which no send or full delete happens without explicit permission and remote AI requires explicit opt-in.
- Route remote AI requests through a backend-mediated proxy rather than direct client-to-provider calls.
- Execute agents on-device first, with optional backend-assisted execution for remote AI tasks.
- Maintain a local-first synced audit log with append-only immutable records for trust-sensitive actions.
- Use standard Apple background task APIs for sync and processing.
- Use Apple-native logging and metrics first for observability.
- Treat the locked UX direction and UX specification as canonical v1 category truth.
- Use feature-first modular organization with strong boundaries between UI, domain logic, provider integrations, local persistence, AI orchestration, and audit/trust systems.
- Isolate provider-specific integration details to provider sync layers and normalize all provider payloads into unified internal models at the boundary.
- Keep AI runtime provider-agnostic and operating only on unified internal models.
- Use unidirectional data flow and feature-owned state.
- Use structured domain event names in camelCase dot notation.
- Keep user-facing errors friendly and technical error details separate in logs.
- Prefer skeleton states and inline progress over blocking spinners or modals for normal loading.
- Treat audit events as local-first append-only immutable records.
- Backend subscription and entitlement enforcement can be deferred to v2, but architecture should preserve that expansion path.

### UX Design Requirements

UX-DR1: Implement the locked v1 UX direction from `locked-assets/ask-ernest-v1-locked-ux-direction.jpg` as the canonical visual and interaction reference for dashboard, category detail, email detail, onboarding, and Mac triage layout.
UX-DR2: Implement a grouped summary list as the home screen foundation, using top-level Email GPS categories as the primary navigation structure.
UX-DR3: Implement the canonical top-level v1 Email GPS categories as Your Name / For You, To Respond, Review, Responded, Waiting On, Receipts / Financials, and Newsletters, with the highest-priority category visually emphasized. Treat user-defined/custom agents as a separate agent area, not as a fixed top-level Email GPS category.
UX-DR4: Build the iPhone triage dashboard to show category rows with category icon, category name, count badge, preview text for recent emails, and clear quick-glance hierarchy.
UX-DR5: Build a grouped category summary row reusable component with states for needs attention, empty, updating, error, and selected.
UX-DR6: Add category color variants that consistently style the icon, count badge, and swipe action tray for each top-level bucket.
UX-DR7: Build the iPhone category detail screen with a list of emails, clear “Why For You?” / explanation affordances, swipe-driven recategorization, and visible post-action confirmation.
UX-DR8: Implement quick swipe reclassification so users can reclassify a miscategorized email with minimal friction and see the email moved immediately when successful.
UX-DR9: Provide explicit failure feedback when recategorization or other trust-sensitive actions fail, preserving user intent and recoverability.
UX-DR10: Build the iPhone email detail screen with readable message content, attachment presentation, a “Why this is here” trust explanation surface, a primary reply action, and a secondary “Not for You” / recategorization action.
UX-DR11: Build the iPhone onboarding flow as a four-step trust-building sequence: connect account, suggest helpful agents, accept-first/customize-later, and land in first useful inbox.
UX-DR12: Show explicit, trust-preserving recovery states during onboarding for account connection failure and local model unavailable, with clear next actions.
UX-DR13: Build the Mac experience as a native multi-column layout with persistent sidebar, category list, email list, detail pane, and keyboard-first interaction support.
UX-DR14: Keep information hierarchy consistent across iPhone and Mac even when presentation differs by platform.
UX-DR15: Use adaptive navigation by platform: iPhone tab bar plus triage navigation panel; Mac persistent sidebar.
UX-DR16: Make search contextual by default to the current category, with an explicit option to switch to global search.
UX-DR17: Support lightweight filtering for Unread, Date, Category, and Account.
UX-DR18: Use Apple-native foundation components for lists, navigation, sheets, buttons, text fields, toggles, and menus, with custom components layered on top for differentiated triage and trust workflows.
UX-DR19: Define and use a design token layer for typography, spacing, color, elevation, icon treatment, and hierarchy.
UX-DR20: Use a neutral base color system with restrained accent colors for hierarchy, bucket identity, and semantic state communication.
UX-DR21: Use Apple system typography with strong scanning hierarchy and highly legible body text.
UX-DR22: Use an 8pt spacing foundation with balanced, airy layout spacing to reduce cognitive load in triage-heavy views.
UX-DR23: Build a reusable component library that includes grouped category summary row, email row, correction/reclassification control, agent setup card, audit log item, AI explanation/trust surfaces, and category empty/updating states.
UX-DR24: Use banners or toasts for most success and informational feedback, and use modals when user action, confirmation, or recovery input is required.
UX-DR25: Ensure success feedback feels clear and affirming, informational feedback feels quiet, warning feedback feels calm, and error feedback is actionable and helpful.
UX-DR26: Preserve a calm, minimal, Apple-native visual language with strong spacing and hierarchy rather than dashboard-heavy cards.
UX-DR27: Prioritize touch-first interaction patterns on iPhone and keyboard/mouse-first patterns on Mac.
UX-DR28: Ensure the triage dashboard is the first view users see on iPhone.
UX-DR29: Support VoiceOver-friendly labels, color-independent meaning, large tap targets, swipe alternatives, and keyboard accessibility where relevant.
UX-DR30: Build reduced-motion-aware interactions and maintain high contrast clarity and larger text friendliness as part of the visual foundation.
UX-DR31: Validate key trust-sensitive UX flows on real iPhone and Mac devices, including navigation, triage summary rows, correction flows, feedback states, and email detail actions.

### FR Coverage Map

FR1: Epic 6 - Expanded multi-account access through paid plan limits
FR2: Epic 1 - Connect Gmail account during onboarding
FR3: Epic 1 - Connect Outlook account during onboarding
FR4: Epic 1 - Connect IMAP account during onboarding
FR5: Epic 1 - View a first unified inbox after connection
FR6: Epic 2 - Read email within triage and category flows
FR7: Epic 3 - Compose and reply safely from the client
FR8: Epic 3 - Attach files to outgoing email
FR9: Epic 3 - Attach photos to outgoing email
FR10: Epic 2 - Navigate clear high-level triage sections
FR11: Epic 2 - See email needing attention now
FR12: Epic 2 - See email waiting on others
FR13: Epic 2 - See email needing a reply
FR14: Epic 2 - See informational-only email
FR15: Epic 2 - Surface important email prominently
FR16: Epic 2 - Group lower-priority email into separate categories
FR17: Epic 2 - Categorize email into logical buckets
FR18: Epic 2 - Use AI-assisted inbox prioritization
FR19: Epic 5 - Receive AI-assisted follow-up suggestions
FR20: Epic 5 - Receive AI-extracted tasks
FR21: Epic 2 - Auto-triage email into categories
FR22: Epic 3 - Use AI-assisted draft replies in compose/reply flows
FR23: Epic 5 - Use local-first AI assistance
FR24: Epic 5 - Choose whether remote AI is allowed
FR25: Epic 5 - Set AI processing preferences
FR26: Epic 5 - Control models used by agent rules/workflows
FR27: Epic 6 - Unlock stronger remote AI as premium capability
FR28: Epic 5 - Understand when AI depends on remote processing
FR29: Epic 1 - Start with predefined agent templates
FR30: Epic 5 - Customize predefined agents
FR31: Epic 5 - Create custom agents
FR32: Epic 5 - Define allowed agent actions
FR33: Epic 5 - Configure agents to categorize or tag email
FR34: Epic 5 - Configure agents to draft replies
FR35: Epic 5 - Configure agents to extract tasks
FR36: Epic 5 - Configure agents to suggest calendar actions
FR37: Epic 5 - Configure agents to create reminders
FR38: Epic 5 - Configure agents to move email between sections/categories
FR39: Epic 5 - Configure agents to prepare summaries
FR40: Epic 5 - Configure agents to call approved external tools
FR41: Epic 4 - Review and correct miscategorized email
FR42: Epic 4 - Teach future categorization through corrections
FR43: Epic 4 - Improve Ernest through corrective actions
FR44: Epic 3 - Prevent sending without explicit permission
FR45: Epic 3 - Prevent full deletion without explicit permission
FR46: Epic 4 - Review audit log of AI and user-directed actions
FR47: Epic 4 - See what happened, when, and why
FR48: Epic 4 - Recover from AI mistakes without losing trust
FR49: Epic 5 - Connect calendar integrations
FR50: Epic 5 - Allow calendar access for assistance
FR51: Epic 5 - Allow contact-aware assistance
FR52: Epic 5 - Use approved external tools enabled by the user
FR53: Epic 5 - Support future knowledge-tool integrations
FR54: Epic 1 - Receive local important-email notifications
FR55: Epic 1 - Use Ask Ernest on iPhone
FR56: Epic 1 - Use Ask Ernest on Mac
FR57: Epic 1 - Experience continuity across mobile and desktop
FR58: Epic 1 - Continue core local capabilities offline
FR59: Epic 6 - Use a free tier with limited capability
FR60: Epic 6 - Access paid advanced workflows and stronger AI
FR61: Epic 6 - Use limited agents/tools on the free tier
FR62: Epic 6 - Upgrade for more complex workflow assistance
FR63: Epic 1 - Enforce one connected account on free tier at onboarding

## Epic List

### Epic 1: Connect Accounts and Reach a First Useful Inbox
Users can connect an email account, accept guided setup, and land in a trustworthy first triaged inbox on iPhone and Mac.
**FRs covered:** FR2, FR3, FR4, FR5, FR10, FR15, FR17, FR29, FR54, FR55, FR56, FR57, FR58, FR63

### Epic 2: Triage Email into Clear Categories and Act on Priority
Users can navigate the triage system, open categories, read email, and move through what matters first instead of brute-forcing the inbox.
**FRs covered:** FR6, FR10, FR11, FR12, FR13, FR14, FR15, FR16, FR17, FR18, FR21

### Epic 3: Reply, Compose, and Complete Email Work Safely
Users can read, reply, compose, and send email with attachments while retaining explicit approval over trust-sensitive actions.
**FRs covered:** FR7, FR8, FR9, FR22, FR44, FR45

### Epic 4: Correct Ernest and Build Trust Through Learning
Users can correct misclassifications, teach Ernest their preferences, understand why email was placed somewhere, and recover from mistakes without losing trust.
**FRs covered:** FR41, FR42, FR43, FR46, FR47, FR48

### Epic 5: Configure Agents, AI Modes, and Helpful Automations
Users can manage predefined and custom agents, choose local vs remote AI behavior, and enable bounded automations such as summaries, task extraction, reminders, and tool-assisted actions.
**FRs covered:** FR19, FR20, FR23, FR24, FR25, FR26, FR28, FR30, FR31, FR32, FR33, FR34, FR35, FR36, FR37, FR38, FR39, FR40, FR49, FR50, FR51, FR52, FR53

### Epic 6: Upgrade to Advanced Capability and Expanded Account Access
Users can understand plan limits, upgrade for more advanced workflows, and unlock more accounts, stronger AI, and more agents/tools.
**FRs covered:** FR1, FR27, FR59, FR60, FR61, FR62

## Ready-for-Dev Story Artifact Index

| Story | Status | Canonical story file |
| --- | --- | --- |
| Story 1.1: Create the multiplatform app shell | ready-for-dev | [_bmad-output/implementation-artifacts/1-1-create-multiplatform-app-shell.md](../implementation-artifacts/1-1-create-multiplatform-app-shell.md) |
| Story 1.2: Establish the local app architecture foundation | ready-for-dev | [_bmad-output/implementation-artifacts/1-2-establish-local-app-architecture-foundation.md](../implementation-artifacts/1-2-establish-local-app-architecture-foundation.md) |
| Story 1.3: Connect an IMAP account during onboarding | ready-for-dev | [_bmad-output/implementation-artifacts/1-3-connect-imap-account-during-onboarding.md](../implementation-artifacts/1-3-connect-imap-account-during-onboarding.md) |
| Story 1.4: Connect a Gmail account during onboarding | ready-for-dev | [_bmad-output/implementation-artifacts/1-4-connect-gmail-account-during-onboarding.md](../implementation-artifacts/1-4-connect-gmail-account-during-onboarding.md) |
| Story 1.5: Connect an Outlook account during onboarding | ready-for-dev | [_bmad-output/implementation-artifacts/1-5-connect-outlook-account-during-onboarding.md](../implementation-artifacts/1-5-connect-outlook-account-during-onboarding.md) |
| Story 1.6: Enforce free-tier account limits during account setup | ready-for-dev | [_bmad-output/implementation-artifacts/1-6-enforce-free-tier-account-limits-during-account-setup.md](../implementation-artifacts/1-6-enforce-free-tier-account-limits-during-account-setup.md) |
| Story 1.7: Accept suggested starter agents and finish onboarding | ready-for-dev | [_bmad-output/implementation-artifacts/1-7-accept-suggested-starter-agents-and-finish-onboarding.md](../implementation-artifacts/1-7-accept-suggested-starter-agents-and-finish-onboarding.md) |
| Story 1.8: Show the first triaged inbox on iPhone | ready-for-dev | [_bmad-output/implementation-artifacts/1-8-show-first-triaged-inbox-on-iphone.md](../implementation-artifacts/1-8-show-first-triaged-inbox-on-iphone.md) |
| Story 1.9: Show the triaged inbox on Mac with native multi-column layout | ready-for-dev | [_bmad-output/implementation-artifacts/1-9-show-triaged-inbox-on-mac-with-native-multi-column-layout.md](../implementation-artifacts/1-9-show-triaged-inbox-on-mac-with-native-multi-column-layout.md) |
| Story 1.10: Support offline-ready local inbox access and local notifications | ready-for-dev | [_bmad-output/implementation-artifacts/1-10-support-offline-ready-local-inbox-access-and-local-notifications.md](../implementation-artifacts/1-10-support-offline-ready-local-inbox-access-and-local-notifications.md) |
| Story 2.1: Show the triage dashboard and category summary on iPhone and Mac | ready-for-dev | [_bmad-output/implementation-artifacts/2-1-triage-dashboard-and-category-summary.md](../implementation-artifacts/2-1-triage-dashboard-and-category-summary.md) |
| Story 2.2: Open a category and review its email list on iPhone and Mac | ready-for-dev | [_bmad-output/implementation-artifacts/2-2-category-detail-and-drill-in.md](../implementation-artifacts/2-2-category-detail-and-drill-in.md) |
| Story 2.3: Open and read an email detail view on iPhone and Mac | ready-for-dev | [_bmad-output/implementation-artifacts/2-3-email-detail-reading-surface.md](../implementation-artifacts/2-3-email-detail-reading-surface.md) |
| Story 2.4: Reclassify a miscategorized email and confirm the correction | ready-for-dev | [_bmad-output/implementation-artifacts/2-4-quick-recategorization-and-correction.md](../implementation-artifacts/2-4-quick-recategorization-and-correction.md) |
| Story 2.5: Move through priority email first in a focused triage flow | ready-for-dev | [_bmad-output/implementation-artifacts/2-5-priority-first-triage-pass.md](../implementation-artifacts/2-5-priority-first-triage-pass.md) |
| Story 2.6: Preserve triage clarity through offline, empty, and edge-state behavior | ready-for-dev | [_bmad-output/implementation-artifacts/2-6-triage-polish-offline-and-edge-states.md](../implementation-artifacts/2-6-triage-polish-offline-and-edge-states.md) |
| Story 3.1: Open compose and reply surfaces from triage and email detail | ready-for-dev | [_bmad-output/implementation-artifacts/3-1-compose-and-reply-entry-surfaces.md](../implementation-artifacts/3-1-compose-and-reply-entry-surfaces.md) |
| Story 3.2: Send email only with explicit user permission and clear confirmation | ready-for-dev | [_bmad-output/implementation-artifacts/3-2-safe-send-with-explicit-permission.md](../implementation-artifacts/3-2-safe-send-with-explicit-permission.md) |
| Story 3.3: Attach files and photos while composing or replying | ready-for-dev | [_bmad-output/implementation-artifacts/3-3-file-and-photo-attachments.md](../implementation-artifacts/3-3-file-and-photo-attachments.md) |
| Story 3.4: Generate and review AI-assisted draft replies | ready-for-dev | [_bmad-output/implementation-artifacts/3-4-ai-assisted-draft-replies.md](../implementation-artifacts/3-4-ai-assisted-draft-replies.md) |
| Story 3.5: Preserve trust through compose, send, and recovery edge states | ready-for-dev | [_bmad-output/implementation-artifacts/3-5-compose-send-polish-and-recovery.md](../implementation-artifacts/3-5-compose-send-polish-and-recovery.md) |
| Story 4.1: Show why an email is here and what action path led to it | ready-for-dev | [_bmad-output/implementation-artifacts/4-1-explanation-and-action-provenance.md](../implementation-artifacts/4-1-explanation-and-action-provenance.md) |
| Story 4.2: Turn user corrections into structured learning signals | ready-for-dev | [_bmad-output/implementation-artifacts/4-2-correction-learning-signals.md](../implementation-artifacts/4-2-correction-learning-signals.md) |
| Story 4.3: Review a timeline of AI and user-directed actions | ready-for-dev | [_bmad-output/implementation-artifacts/4-3-audit-log-timeline.md](../implementation-artifacts/4-3-audit-log-timeline.md) |
| Story 4.4: Recover cleanly when Ernest gets something wrong | ready-for-dev | [_bmad-output/implementation-artifacts/4-4-trust-recovery-when-ernest-is-wrong.md](../implementation-artifacts/4-4-trust-recovery-when-ernest-is-wrong.md) |
| Story 4.5: Preserve trust through review, explanation, audit, and recovery edge states | ready-for-dev | [_bmad-output/implementation-artifacts/4-5-trust-review-polish-and-edge-states.md](../implementation-artifacts/4-5-trust-review-polish-and-edge-states.md) |
| Story 5.1: Choose how Ernest uses local and remote AI for assistance | ready-for-dev | [_bmad-output/implementation-artifacts/5-1-ai-processing-mode-controls.md](../implementation-artifacts/5-1-ai-processing-mode-controls.md) |
| Story 5.2: Customize predefined agents and choose what actions they may take | ready-for-dev | [_bmad-output/implementation-artifacts/5-2-customize-predefined-agents-and-bounded-actions.md](../implementation-artifacts/5-2-customize-predefined-agents-and-bounded-actions.md) |
| Story 5.3: Create a custom agent for a category of email | ready-for-dev | [_bmad-output/implementation-artifacts/5-3-create-custom-agents.md](../implementation-artifacts/5-3-create-custom-agents.md) |
| Story 5.4: Surface follow-up suggestions, extracted tasks, and helpful summaries | ready-for-dev | [_bmad-output/implementation-artifacts/5-4-helpful-automations-followups-tasks-summaries.md](../implementation-artifacts/5-4-helpful-automations-followups-tasks-summaries.md) |
| Story 5.5: Connect calendar, contacts, and approved external tools for bounded assistance | ready-for-dev | [_bmad-output/implementation-artifacts/5-5-calendar-contacts-and-approved-tools.md](../implementation-artifacts/5-5-calendar-contacts-and-approved-tools.md) |
| Story 5.6: Choose AI models per workflow and understand when remote AI is required | ready-for-dev | [_bmad-output/implementation-artifacts/5-6-model-selection-and-remote-dependency-clarity.md](../implementation-artifacts/5-6-model-selection-and-remote-dependency-clarity.md) |
| Story 5.7: Preserve trust through agent, automation, and AI configuration edge states | ready-for-dev | [_bmad-output/implementation-artifacts/5-7-agent-and-automation-polish-recovery.md](../implementation-artifacts/5-7-agent-and-automation-polish-recovery.md) |
| Story 6.1: Show free vs paid capability boundaries clearly | ready-for-dev | [_bmad-output/implementation-artifacts/6-1-free-vs-paid-capability-visibility.md](../implementation-artifacts/6-1-free-vs-paid-capability-visibility.md) |
| Story 6.2: Enforce free-tier limits on agents, tools, and advanced AI capability | ready-for-dev | [_bmad-output/implementation-artifacts/6-2-enforce-free-tier-capability-limits.md](../implementation-artifacts/6-2-enforce-free-tier-capability-limits.md) |
| Story 6.3: Unlock multiple email accounts through upgrade | ready-for-dev | [_bmad-output/implementation-artifacts/6-3-unlock-multiple-accounts-through-upgrade.md](../implementation-artifacts/6-3-unlock-multiple-accounts-through-upgrade.md) |
| Story 6.4: Guide users through upgrade with clear value explanation | ready-for-dev | [_bmad-output/implementation-artifacts/6-4-upgrade-flow-and-value-explanation.md](../implementation-artifacts/6-4-upgrade-flow-and-value-explanation.md) |
| Story 6.5: Preserve trust through entitlement, upgrade, and plan-limit edge states | ready-for-dev | [_bmad-output/implementation-artifacts/6-5-entitlement-polish-recovery-and-edge-states.md](../implementation-artifacts/6-5-entitlement-polish-recovery-and-edge-states.md) |

## Epic 2: Triage Email into Clear Categories and Act on Priority

Users can navigate the triage system, open categories, read email, and move through what matters first instead of brute-forcing the inbox.

### Story 2.1: Show the triage dashboard and category summary on iPhone and Mac

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/2-1-triage-dashboard-and-category-summary.md](../implementation-artifacts/2-1-triage-dashboard-and-category-summary.md)

As a user,
I want Ask Ernest to open into a clear triage dashboard with category summaries,
So that I can immediately understand what matters and choose where to focus first.

### Story 2.2: Open a category and review its email list on iPhone and Mac

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/2-2-category-detail-and-drill-in.md](../implementation-artifacts/2-2-category-detail-and-drill-in.md)

As a user,
I want to open a triage category and review the emails inside it,
So that I can move from summary-level clarity into focused action on the messages that matter.

### Story 2.3: Open and read an email detail view on iPhone and Mac

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/2-3-email-detail-reading-surface.md](../implementation-artifacts/2-3-email-detail-reading-surface.md)

As a user,
I want to open an email from a triage category and read it in a clear detail view,
So that I can understand the message content and decide what to do next without leaving the triage workflow.

### Story 2.4: Reclassify a miscategorized email and confirm the correction

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/2-4-quick-recategorization-and-correction.md](../implementation-artifacts/2-4-quick-recategorization-and-correction.md)

As a user,
I want to quickly move a miscategorized email into the correct category,
So that I can fix visible triage mistakes immediately and keep my inbox organized.

### Story 2.5: Move through priority email first in a focused triage flow

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/2-5-priority-first-triage-pass.md](../implementation-artifacts/2-5-priority-first-triage-pass.md)

As a user,
I want Ask Ernest to guide me through the most important email first,
So that I can make meaningful progress without brute-forcing my inbox.

### Story 2.6: Preserve triage clarity through offline, empty, and edge-state behavior

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/2-6-triage-polish-offline-and-edge-states.md](../implementation-artifacts/2-6-triage-polish-offline-and-edge-states.md)

As a user,
I want Ask Ernest to stay clear and trustworthy when triage is empty, updating, offline, or partially unavailable,
So that I do not lose confidence when the happy path is interrupted.

## Epic 3: Reply, Compose, and Complete Email Work Safely

Users can read, reply, compose, and send email with attachments while retaining explicit approval over trust-sensitive actions.

### Story 3.1: Open compose and reply surfaces from triage and email detail

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/3-1-compose-and-reply-entry-surfaces.md](../implementation-artifacts/3-1-compose-and-reply-entry-surfaces.md)

As a user,
I want to start composing a new email or replying to an existing one from within Ask Ernest,
So that I can act on email without leaving the product’s triage workflow.

### Story 3.2: Send email only with explicit user permission and clear confirmation

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/3-2-safe-send-with-explicit-permission.md](../implementation-artifacts/3-2-safe-send-with-explicit-permission.md)

As a user,
I want Ask Ernest to send email only when I explicitly choose to send it,
So that I can trust the product never acts on my behalf without clear permission.

### Story 3.3: Attach files and photos while composing or replying

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/3-3-file-and-photo-attachments.md](../implementation-artifacts/3-3-file-and-photo-attachments.md)

As a user,
I want to attach files or photos to an outgoing email,
So that I can complete normal email work from within Ask Ernest.

### Story 3.4: Generate and review AI-assisted draft replies

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/3-4-ai-assisted-draft-replies.md](../implementation-artifacts/3-4-ai-assisted-draft-replies.md)

As a user,
I want Ask Ernest to generate a draft reply for an email,
So that I can respond faster while keeping full control over what gets sent.

### Story 3.5: Preserve trust through compose, send, and recovery edge states

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/3-5-compose-send-polish-and-recovery.md](../implementation-artifacts/3-5-compose-send-polish-and-recovery.md)

As a user,
I want compose, reply, attachment, AI drafting, and send flows to remain understandable when something goes wrong,
So that I can continue email work without losing trust or progress.

## Epic 4: Correct Ernest and Build Trust Through Learning

Users can correct misclassifications, teach Ernest their preferences, understand why email was placed somewhere, and recover from mistakes without losing trust.

### Story 4.1: Show why an email is here and what action path led to it

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/4-1-explanation-and-action-provenance.md](../implementation-artifacts/4-1-explanation-and-action-provenance.md)

As a user,
I want to understand why an email is in a given category and what action path led to that state,
So that I can trust Ernest’s behavior and judge whether it needs correction.

### Story 4.2: Turn user corrections into structured learning signals

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/4-2-correction-learning-signals.md](../implementation-artifacts/4-2-correction-learning-signals.md)

As a user,
I want Ernest to learn from the corrections I make,
So that future categorization becomes more useful without requiring me to manage a complex training system.

### Story 4.3: Review a timeline of AI and user-directed actions

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/4-3-audit-log-timeline.md](../implementation-artifacts/4-3-audit-log-timeline.md)

As a user,
I want to review a timeline of important AI and user-directed actions,
So that I can see what happened, when it happened, and why I should trust the system’s behavior.

### Story 4.4: Recover cleanly when Ernest gets something wrong

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/4-4-trust-recovery-when-ernest-is-wrong.md](../implementation-artifacts/4-4-trust-recovery-when-ernest-is-wrong.md)

As a user,
I want to recover quickly and confidently when Ernest makes a mistake,
So that I can continue using the product without losing trust.

### Story 4.5: Preserve trust through review, explanation, audit, and recovery edge states

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/4-5-trust-review-polish-and-edge-states.md](../implementation-artifacts/4-5-trust-review-polish-and-edge-states.md)

As a user,
I want explanation, correction-learning, audit, and recovery flows to stay understandable when information is incomplete or something goes wrong,
So that I can continue trusting Ernest even outside the happy path.

## Epic 5: Configure Agents, AI Modes, and Helpful Automations

Users can manage predefined and custom agents, choose local vs remote AI behavior, and enable bounded automations such as summaries, task extraction, reminders, and tool-assisted actions.

### Story 5.1: Choose how Ernest uses local and remote AI for assistance

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/5-1-ai-processing-mode-controls.md](../implementation-artifacts/5-1-ai-processing-mode-controls.md)

As a user,
I want to control whether Ernest uses local AI only, asks me each time, or allows approved remote AI,
So that I can balance privacy, trust, and capability in a way that fits my preferences.

### Story 5.2: Customize predefined agents and choose what actions they may take

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/5-2-customize-predefined-agents-and-bounded-actions.md](../implementation-artifacts/5-2-customize-predefined-agents-and-bounded-actions.md)

As a user,
I want to customize Ernest’s predefined agents and choose which actions they are allowed to take,
So that I can shape automation around my preferences without losing control.

### Story 5.3: Create a custom agent for a category of email

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/5-3-create-custom-agents.md](../implementation-artifacts/5-3-create-custom-agents.md)

As a user,
I want to create a custom agent for a specific category of email,
So that Ernest can help me handle workflows that matter to me personally.

### Story 5.4: Surface follow-up suggestions, extracted tasks, and helpful summaries

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/5-4-helpful-automations-followups-tasks-summaries.md](../implementation-artifacts/5-4-helpful-automations-followups-tasks-summaries.md)

As a user,
I want Ernest to surface helpful follow-up suggestions, extracted tasks, and summaries from my email,
So that I can act faster without manually extracting everything myself.

### Story 5.5: Connect calendar, contacts, and approved external tools for bounded assistance

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/5-5-calendar-contacts-and-approved-tools.md](../implementation-artifacts/5-5-calendar-contacts-and-approved-tools.md)

As a user,
I want Ernest to use calendar, contacts, and approved external tools when I allow them,
So that helpful automations can become more context-aware without giving up control.

### Story 5.6: Choose AI models per workflow and understand when remote AI is required

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/5-6-model-selection-and-remote-dependency-clarity.md](../implementation-artifacts/5-6-model-selection-and-remote-dependency-clarity.md)

As a user,
I want to choose which AI models Ernest uses for specific workflows and clearly understand when remote AI is required,
So that I can balance quality, privacy, and trust with more precision.

### Story 5.7: Preserve trust through agent, automation, and AI configuration edge states

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/5-7-agent-and-automation-polish-recovery.md](../implementation-artifacts/5-7-agent-and-automation-polish-recovery.md)

As a user,
I want agent, automation, integration, and AI configuration flows to remain understandable when something is unavailable, denied, partial, or fails,
So that I can keep using Ernest’s advanced features without losing trust or control.

## Epic 6: Upgrade to Advanced Capability and Expanded Account Access

Users can understand plan limits, upgrade for more advanced workflows, and unlock more accounts, stronger AI, and more agents/tools.

### Story 6.1: Show free vs paid capability boundaries clearly

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/6-1-free-vs-paid-capability-visibility.md](../implementation-artifacts/6-1-free-vs-paid-capability-visibility.md)

As a user,
I want to understand which capabilities are included for free and which require an upgrade,
So that I can make informed decisions about how to use and expand Ernest.

### Story 6.2: Enforce free-tier limits on agents, tools, and advanced AI capability

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/6-2-enforce-free-tier-capability-limits.md](../implementation-artifacts/6-2-enforce-free-tier-capability-limits.md)

As a free-tier user,
I want Ernest to enforce my plan’s limits clearly and predictably,
So that I understand what is available now and what requires an upgrade.

### Story 6.3: Unlock multiple email accounts through upgrade

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/6-3-unlock-multiple-accounts-through-upgrade.md](../implementation-artifacts/6-3-unlock-multiple-accounts-through-upgrade.md)

As a user,
I want upgrading to unlock support for multiple connected email accounts,
So that Ernest can become more useful across my full email workflow.

### Story 6.4: Guide users through upgrade with clear value explanation

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/6-4-upgrade-flow-and-value-explanation.md](../implementation-artifacts/6-4-upgrade-flow-and-value-explanation.md)

As a user,
I want a clear and trustworthy upgrade flow,
So that I can understand why upgrading is useful and choose it without confusion or pressure.

### Story 6.5: Preserve trust through entitlement, upgrade, and plan-limit edge states

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/6-5-entitlement-polish-recovery-and-edge-states.md](../implementation-artifacts/6-5-entitlement-polish-recovery-and-edge-states.md)

As a user,
I want plan limits, upgrade states, and entitlement changes to remain understandable when something is partial, delayed, or fails,
So that I can trust Ernest’s commercial model without confusion or false promises.

## Epic 1: Connect Accounts and Reach a First Useful Inbox

Users can connect an email account, accept guided setup, and land in a trustworthy first triaged inbox on iPhone and Mac.

### Story 1.1: Create the multiplatform app shell

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/1-1-create-multiplatform-app-shell.md](../implementation-artifacts/1-1-create-multiplatform-app-shell.md)

As a user,
I want Ask Ernest to launch on iPhone and Mac,
So that I can access the product on both supported platforms.

### Story 1.2: Establish the local app architecture foundation

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/1-2-establish-local-app-architecture-foundation.md](../implementation-artifacts/1-2-establish-local-app-architecture-foundation.md)

As a user,
I want Ask Ernest's local app foundation to protect my email data and behave consistently on iPhone and Mac,
So that I can trust the product before connecting accounts or relying on AI assistance.

### Story 1.3: Connect an IMAP account during onboarding

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/1-3-connect-imap-account-during-onboarding.md](../implementation-artifacts/1-3-connect-imap-account-during-onboarding.md)

As a new user,
I want to connect an IMAP email account during onboarding,
So that Ask Ernest can access my email and begin setup.

### Story 1.4: Connect a Gmail account during onboarding

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/1-4-connect-gmail-account-during-onboarding.md](../implementation-artifacts/1-4-connect-gmail-account-during-onboarding.md)

As a new user,
I want to connect a Gmail account during onboarding,
So that Ask Ernest can access my Gmail and begin setup.

### Story 1.5: Connect an Outlook account during onboarding

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/1-5-connect-outlook-account-during-onboarding.md](../implementation-artifacts/1-5-connect-outlook-account-during-onboarding.md)

As a new user,
I want to connect an Outlook account during onboarding,
So that Ask Ernest can access my Outlook email and begin setup.

### Story 1.6: Enforce free-tier account limits during account setup

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/1-6-enforce-free-tier-account-limits-during-account-setup.md](../implementation-artifacts/1-6-enforce-free-tier-account-limits-during-account-setup.md)

As a free-tier user,
I want clear limits on connected accounts,
So that I understand what is available before upgrading.

### Story 1.7: Accept suggested starter agents and finish onboarding

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/1-7-accept-suggested-starter-agents-and-finish-onboarding.md](../implementation-artifacts/1-7-accept-suggested-starter-agents-and-finish-onboarding.md)

As a new user,
I want Ernest to suggest a useful starter setup,
So that I can reach value quickly without complex configuration.

### Story 1.8: Show the first triaged inbox on iPhone

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/1-8-show-first-triaged-inbox-on-iphone.md](../implementation-artifacts/1-8-show-first-triaged-inbox-on-iphone.md)

As a user,
I want a grouped triage dashboard on iPhone,
So that I can immediately see what matters.

### Story 1.9: Show the triaged inbox on Mac with native multi-column layout

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/1-9-show-triaged-inbox-on-mac-with-native-multi-column-layout.md](../implementation-artifacts/1-9-show-triaged-inbox-on-mac-with-native-multi-column-layout.md)

As a Mac user,
I want the same triage model in a desktop layout,
So that I can work efficiently with keyboard and larger screen space.

### Story 1.10: Support offline-ready local inbox access and local notifications

**Status:** ready-for-dev  
**Canonical story file:** [_bmad-output/implementation-artifacts/1-10-support-offline-ready-local-inbox-access-and-local-notifications.md](../implementation-artifacts/1-10-support-offline-ready-local-inbox-access-and-local-notifications.md)

As a user,
I want previously synced email and important local alerts to keep working offline where possible,
So that Ask Ernest remains useful when connectivity changes.

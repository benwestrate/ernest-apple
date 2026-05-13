---
stepsCompleted:
  - document-discovery
  - prd-analysis
  - epic-coverage-validation
  - ux-alignment
  - epic-quality-review
  - final-assessment
filesIncluded:
  prd: /Users/ben/Developer/repos/ernest-worktrees/ios/_bmad-output/planning-artifacts/prd.md
  architecture: /Users/ben/Developer/repos/ernest-worktrees/ios/_bmad-output/planning-artifacts/architecture.md
  epics: /Users/ben/Developer/repos/ernest-worktrees/ios/_bmad-output/planning-artifacts/epics.md
  ux: /Users/ben/Developer/repos/ernest-worktrees/ios/_bmad-output/planning-artifacts/ux-design-specification.md
---
# Implementation Readiness Assessment Report

**Date:** 2026-05-11
**Project:** ios

## Document Inventory

### PRD
- `/Users/ben/Developer/repos/ernest-worktrees/ios/_bmad-output/planning-artifacts/prd.md`

### Architecture
- `/Users/ben/Developer/repos/ernest-worktrees/ios/_bmad-output/planning-artifacts/architecture.md`

### Epics & Stories
- `/Users/ben/Developer/repos/ernest-worktrees/ios/_bmad-output/planning-artifacts/epics.md`

### UX
- `/Users/ben/Developer/repos/ernest-worktrees/ios/_bmad-output/planning-artifacts/ux-design-specification.md`

## Discovery Notes
- No duplicate whole/sharded document formats found.
- No missing required document types found.

## PRD Analysis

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

Total FRs: 63

### Non-Functional Requirements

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

Total NFRs: 17

### Additional Requirements

- Users should reach inbox clarity within 5 minutes of opening the app.
- The product should support a meaningful offline story for local triage and on-device interaction.
- Remote AI capabilities must degrade gracefully without connectivity.
- Native Apple-platform implementation is required for iPhone and Mac; iPad is out of scope for v1.
- Permissions should be requested just in time rather than broadly upfront.
- The system must maintain a complete and thorough audit log whenever AI manipulates or changes information or takes an action for the user.
- The product should use local notifications rather than push notifications for v1.
- The implementation should prioritize native Apple-platform experiences over cross-platform abstraction.
- Free tier and paid tier packaging introduce product and implementation constraints around account and capability limits.

### PRD Completeness Assessment

The PRD is materially complete for readiness analysis. It clearly defines product scope, target users, core journeys, functional requirements, non-functional requirements, trust constraints, platform scope, and phased delivery intent. The main strength is strong articulation of trust, privacy, and correction-loop expectations. The main weakness is that several requirements remain qualitative rather than operationally specified, especially around categorization accuracy, agent configuration depth, audit-log detail, sync behavior, and monetization entitlements, which may require tighter definition during downstream validation.

## Epic Coverage Validation

### Coverage Matrix

| FR Number | PRD Requirement | Epic Coverage | Status |
| --------- | --------------- | ------------- | ------ |
| FR1 | Users can connect multiple email accounts to Ask Ernest. | Epic 6 - Expanded multi-account access through paid plan limits | ✓ Covered |
| FR2 | Users can connect Gmail accounts to Ask Ernest. | Epic 1 - Connect Gmail account during onboarding | ✓ Covered |
| FR3 | Users can connect Outlook accounts to Ask Ernest. | Epic 1 - Connect Outlook account during onboarding | ✓ Covered |
| FR4 | Users can connect IMAP accounts to Ask Ernest. | Epic 1 - Connect IMAP account during onboarding | ✓ Covered |
| FR5 | Users can view a unified cross-account inbox. | Epic 1 - View a first unified inbox after connection | ✓ Covered |
| FR6 | Users can view email within Ask Ernest as a full email client. | Epic 2 - Read email within triage and category flows | ✓ Covered |
| FR7 | Users can compose and reply to email from within Ask Ernest. | Epic 3 - Compose and reply safely from the client | ✓ Covered |
| FR8 | Users can attach files to outgoing email. | Epic 3 - Attach files to outgoing email | ✓ Covered |
| FR9 | Users can attach photos to outgoing email. | Epic 3 - Attach photos to outgoing email | ✓ Covered |
| FR10 | Users can view email organized into clear high-level sections for triage. | Epic 2 - Navigate clear high-level triage sections | ✓ Covered |
| FR11 | Users can see which email needs attention now. | Epic 2 - See email needing attention now | ✓ Covered |
| FR12 | Users can see which email is waiting on others. | Epic 2 - See email waiting on others | ✓ Covered |
| FR13 | Users can see which email needs a reply. | Epic 2 - See email needing a reply | ✓ Covered |
| FR14 | Users can see which email is informational only. | Epic 2 - See informational-only email | ✓ Covered |
| FR15 | Users can have important email surfaced prominently. | Epic 2 - Surface important email prominently | ✓ Covered |
| FR16 | Users can have lower-priority email grouped into separate categories. | Epic 2 - Group lower-priority email into separate categories | ✓ Covered |
| FR17 | Users can have email categorized into logical buckets. | Epic 2 - Categorize email into logical buckets | ✓ Covered |
| FR18 | Users can receive AI-assisted inbox prioritization. | Epic 2 - Use AI-assisted inbox prioritization | ✓ Covered |
| FR19 | Users can receive AI-assisted follow-up suggestions. | Epic 5 - Receive AI-assisted follow-up suggestions | ✓ Covered |
| FR20 | Users can receive AI-extracted tasks from email. | Epic 5 - Receive AI-extracted tasks | ✓ Covered |
| FR21 | Users can have email auto-triaged into categories. | Epic 2 - Auto-triage email into categories | ✓ Covered |
| FR22 | Users can receive AI-assisted draft replies for email. | Epic 3 - Use AI-assisted draft replies in compose/reply flows | ✓ Covered |
| FR23 | Users can use Ask Ernest with local-first AI assistance. | Epic 5 - Use local-first AI assistance | ✓ Covered |
| FR24 | Users can choose whether external AI models are allowed for their account or workflow. | Epic 5 - Choose whether remote AI is allowed | ✓ Covered |
| FR25 | Users can set AI processing preferences such as Local Only, Ask Every Time, or Remote Allowed. | Epic 5 - Set AI processing preferences | ✓ Covered |
| FR26 | Users can control which models are used for specific agent rules or workflows. | Epic 5 - Control models used by agent rules/workflows | ✓ Covered |
| FR27 | Users can access stronger remote AI capabilities as an optional premium capability. | Epic 6 - Unlock stronger remote AI as premium capability | ✓ Covered |
| FR28 | Users can understand when an AI capability depends on remote processing. | Epic 5 - Understand when AI depends on remote processing | ✓ Covered |
| FR29 | Users can use predefined agent templates for common categories of email. | Epic 1 - Start with predefined agent templates | ✓ Covered |
| FR30 | Users can customize predefined agents. | Epic 5 - Customize predefined agents | ✓ Covered |
| FR31 | Users can create custom agents for specific categories of email. | Epic 5 - Create custom agents | ✓ Covered |
| FR32 | Users can define what actions an agent is allowed to take for a category of email. | Epic 5 - Define allowed agent actions | ✓ Covered |
| FR33 | Users can configure agents to categorize or tag email. | Epic 5 - Configure agents to categorize or tag email | ✓ Covered |
| FR34 | Users can configure agents to draft replies. | Epic 5 - Configure agents to draft replies | ✓ Covered |
| FR35 | Users can configure agents to extract tasks. | Epic 5 - Configure agents to extract tasks | ✓ Covered |
| FR36 | Users can configure agents to suggest calendar actions. | Epic 5 - Configure agents to suggest calendar actions | ✓ Covered |
| FR37 | Users can configure agents to create reminders. | Epic 5 - Configure agents to create reminders | ✓ Covered |
| FR38 | Users can configure agents to move email between sections or categories. | Epic 5 - Configure agents to move email between sections/categories | ✓ Covered |
| FR39 | Users can configure agents to prepare summaries. | Epic 5 - Configure agents to prepare summaries | ✓ Covered |
| FR40 | Users can configure agents to call approved external tools. | Epic 5 - Configure agents to call approved external tools | ✓ Covered |
| FR41 | Users can review and correct miscategorized email. | Epic 4 - Review and correct miscategorized email | ✓ Covered |
| FR42 | Users can tell Ernest how similar email should be categorized in the future. | Epic 4 - Teach future categorization through corrections | ✓ Covered |
| FR43 | Users can teach Ernest their preferences through corrective actions. | Epic 4 - Improve Ernest through corrective actions | ✓ Covered |
| FR44 | Users can rely on Ask Ernest never sending email without explicit permission. | Epic 3 - Prevent sending without explicit permission | ✓ Covered |
| FR45 | Users can rely on Ask Ernest never fully deleting email without explicit permission. | Epic 3 - Prevent full deletion without explicit permission | ✓ Covered |
| FR46 | Users can review an audit log of AI actions, changes, and user-directed operations. | Epic 4 - Review audit log of AI and user-directed actions | ✓ Covered |
| FR47 | Users can see what action was taken, when it occurred, and what agent, model, or rule was responsible. | Epic 4 - See what happened, when, and why | ✓ Covered |
| FR48 | Users can understand and recover from AI mistakes without losing trust in the product. | Epic 4 - Recover from AI mistakes without losing trust | ✓ Covered |
| FR49 | Users can connect calendar integrations to Ask Ernest. | Epic 5 - Connect calendar integrations | ✓ Covered |
| FR50 | Users can allow Ask Ernest to use calendar access for calendar-related assistance. | Epic 5 - Allow calendar access for assistance | ✓ Covered |
| FR51 | Users can allow Ask Ernest to use contact information for contact-aware assistance. | Epic 5 - Allow contact-aware assistance | ✓ Covered |
| FR52 | Users can use external tools approved by the product and enabled by the user. | Epic 5 - Use approved external tools enabled by the user | ✓ Covered |
| FR53 | Users can use Notion or similar external knowledge tools if enabled in future supported integrations. | Epic 5 - Support future knowledge-tool integrations | ✓ Covered |
| FR54 | Users can receive local notifications for important email when importance can be determined on-device. | Epic 1 - Receive local important-email notifications | ✓ Covered |
| FR55 | Users can use Ask Ernest on iPhone. | Epic 1 - Use Ask Ernest on iPhone | ✓ Covered |
| FR56 | Users can use Ask Ernest on Mac. | Epic 1 - Use Ask Ernest on Mac | ✓ Covered |
| FR57 | Users can experience continuity between mobile and desktop usage. | Epic 1 - Experience continuity across mobile and desktop | ✓ Covered |
| FR58 | Users can continue using core local capabilities when offline with previously available data. | Epic 1 - Continue core local capabilities offline | ✓ Covered |
| FR59 | Users can use a free tier of Ask Ernest with limited AI and agent capabilities. | Epic 6 - Use a free tier with limited capability | ✓ Covered |
| FR60 | Users can access paid capabilities for more advanced triage, more agents, more tools, or stronger AI options. | Epic 6 - Access paid advanced workflows and stronger AI | ✓ Covered |
| FR61 | Users can use a limited number of agents and tools on the free tier. | Epic 6 - Use limited agents/tools on the free tier | ✓ Covered |
| FR62 | Users can upgrade when they want more complex workflow assistance. | Epic 6 - Upgrade for more complex workflow assistance | ✓ Covered |
| FR63 | Users on the free tier can connect only one email account. | Epic 1 - Enforce one connected account on free tier at onboarding | ✓ Covered |

### Missing Requirements

- No missing PRD functional requirements were identified in the epics coverage map.
- No extra FRs were found in the epic coverage map that are absent from the PRD.

### Coverage Statistics

- Total PRD FRs: 63
- FRs covered in epics: 63
- Coverage percentage: 100%

## UX Alignment Assessment

### UX Document Status

Found: `/Users/ben/Developer/repos/ernest-worktrees/ios/_bmad-output/planning-artifacts/ux-design-specification.md`

### Alignment Issues

- PRD category framing and UX category framing are directionally aligned but not textually identical. The PRD uses examples such as Today / Waiting On / Needs Reply / FYI, while the UX spec defines the canonical v1 grouped-list categories as Your Name / For You, To Respond, Review, Responded, Waiting On, Receipts / Financials, Newsletters, and Other Agents.
- The architecture explicitly resolves this mismatch by declaring the locked UX direction and UX specification as canonical v1 category truth. This is aligned, but it indicates the PRD should be updated later for terminology consistency.
- UX introduces several concrete interaction and component requirements that are only partially explicit in the PRD, such as grouped summary rows, swipe reclassification, platform-adaptive navigation, contextual search, category color variants, and toast/modal feedback rules. The architecture supports these patterns through feature boundaries and native SwiftUI foundations, but the PRD does not enumerate all of them as product requirements.
- UX emphasizes real-device validation for trust-sensitive flows, VoiceOver checks, keyboard navigation checks, reduced-motion support, and large-text friendliness. The architecture supports accessibility through native Apple foundations, but test strategy and tooling are not deeply specified architecturally.

### Warnings

- Warning: PRD and UX category terminology should be normalized to a single canonical v1 vocabulary to reduce implementation ambiguity.
- Warning: UX behavioral requirements are more detailed than the PRD in several places; if story writers rely only on the PRD, they may under-specify important trust and interaction details.
- Warning: Architecture supports the UX direction at a structural level, but concrete performance budgets for perceived UI responsiveness, search responsiveness, and correction-feedback timing are not yet specified.

## Epic Quality Review

### 🔴 Critical Violations

- Epic decomposition is incomplete. The epic document defines six epics and a full FR coverage map, but only Epic 1 contains story-level breakdown. Epics 2 through 6 do not include their own story decompositions in the provided file, which means most of the implementation plan is not actually story-ready.
- Story 1.2 is a technical foundation story rather than a true user-value story. “Establish the local app architecture foundation” is implementation infrastructure, not direct user-facing value, and therefore violates the stated standard against technical milestone stories.
- Epic 1 is not fully independent in delivery value because Story 1.7 depends conceptually on agent behavior that is primarily elaborated later in Epic 5. While the story frames this as starter setup, the underlying product capability is not clearly decomposed in Epic 1 strongly enough to prove independent delivery.

### 🟠 Major Issues

- Epic 1 Story 1.1 and Story 1.2 are both setup/foundation oriented and could indicate too much technical scaffolding before delivered user value.
- The architecture specifies a starter approach using a clean native SwiftUI app foundation, but the epics do not include an explicit story in the recommended form of “set up initial project from starter template” with cloning/bootstrap/configuration tasks clearly bounded.
- Because stories are missing for Epics 2–6, dependency validation cannot be completed for most of the roadmap. This is a major readiness gap.
- Acceptance criteria quality is generally strong in Epic 1, but some outcomes remain qualitative rather than measurable, such as “shared product identity,” “calm trust-preserving UX direction,” and “useful without requiring immediate connectivity.”
- Database/entity timing rules cannot be validated across the full plan because only Epic 1 stories are present and they do not yet expose the table/entity creation strategy story by story.
- Epic 6 covers monetization and multi-account expansion while Epic 1 includes free-tier account enforcement. This is reasonable, but it creates cross-epic coupling that should be made more explicit to avoid entitlement logic ambiguity.

### 🟡 Minor Concerns

- Story naming is mostly user-centered, but a few titles lean technical rather than outcome-oriented.
- The epics file repeats requirement inventories in full, which is helpful for traceability but increases maintenance burden if requirements change.
- Some acceptance criteria use trust-language that is directionally good but may need later translation into concrete test assertions.

### Best Practices Compliance Summary

- Epic delivers user value: Partial
- Epic can function independently: Partial
- Stories appropriately sized: Partial
- No forward dependencies: Not fully verifiable
- Database tables created when needed: Not verifiable from current story set
- Clear acceptance criteria: Mostly yes for Epic 1
- Traceability to FRs maintained: Yes

### Recommendations

1. Add full story decomposition for Epics 2 through 6 before implementation begins.
2. Refactor Story 1.2 into either:
   - a thin enabling story directly tied to immediate user-visible value, or
   - implementation tasks attached to a user-valued story.
3. Add an explicit project bootstrap story aligned with the architecture starter-template guidance.
4. For every remaining epic, verify story sequencing so no story depends on future stories.
5. Tighten qualitative acceptance criteria into observable system behavior where possible.

## Summary and Recommendations

### Overall Readiness Status

NEEDS WORK

### Critical Issues Requiring Immediate Action

- The epics artifact is not implementation-ready because only Epic 1 has story-level decomposition; Epics 2 through 6 remain at epic-summary level.
- A technical foundation story is present as a first-class story (Story 1.2), which violates the desired user-value-first story standard.
- PRD and UX terminology for canonical category structure are not fully normalized, which could create implementation ambiguity.

### Recommended Next Steps

1. Complete story breakdowns for Epics 2, 3, 4, 5, and 6 with acceptance criteria and dependency validation.
2. Rework technical setup stories so they are either bootstrap stories explicitly allowed by the process or embedded as implementation tasks under user-valued stories.
3. Update the PRD to align category vocabulary and interaction expectations with the canonical UX direction and architecture decision.
4. Tighten measurable acceptance criteria for qualitative behaviors such as calm feedback, continuity, and offline usefulness.
5. Re-run implementation readiness once the epics/story plan is fully decomposed.

### Final Note

This assessment identified issues across epic completeness, story quality, UX/PRD alignment, and specification precision. Functional requirement coverage is strong at the epic level, and the architecture is broadly aligned with the product direction. However, the planning set is not yet fully ready for implementation because most epics are not decomposed into independently executable stories. Address the critical issues before proceeding, or proceed knowingly with elevated delivery risk.

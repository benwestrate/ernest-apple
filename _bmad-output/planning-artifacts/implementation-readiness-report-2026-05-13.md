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

**Date:** 2026-05-13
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

The PRD remains materially complete for readiness analysis. It continues to clearly define product scope, user journeys, trust constraints, platform requirements, and the full requirement inventory. The primary remaining weakness is that some product expectations are still qualitative rather than operationally specified, especially around categorization accuracy, exact learning behavior, audit-detail depth, and entitlement semantics, but these gaps are no longer large enough to block story-level planning.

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

- No missing PRD functional requirements were identified in the epic coverage map.
- No extra FRs were found in the epic coverage map that are absent from the PRD.

### Coverage Statistics

- Total PRD FRs: 63
- FRs covered in epics: 63
- Coverage percentage: 100%

## UX Alignment Assessment

### UX Document Status

Found: `/Users/ben/Developer/repos/ernest-worktrees/ios/_bmad-output/planning-artifacts/ux-design-specification.md`

### Alignment Issues

- The PRD still uses broader shorthand category framing such as Today / Waiting On / Needs Reply / FYI, while the UX specification and architecture define the canonical v1 category structure as Your Name / For You, To Respond, Review, Responded, Waiting On, Receipts / Financials, Newsletters, and Other Agents.
- This mismatch is now partially mitigated because the story decomposition consistently treats the UX/architecture category vocabulary as canonical, but the top-level planning artifacts are still textually inconsistent.
- UX detail remains richer than the PRD in several areas, especially interaction patterns, state behavior, accessibility expectations, and trust-oriented feedback semantics. The new story files now absorb much of that detail, which reduces implementation ambiguity even though the PRD itself is still less precise.
- Architecture remains broadly aligned with the UX direction and continues to support the required trust surfaces, feature boundaries, and platform-specific layouts.

### Warnings

- Warning: The epics master document (`epics.md`) still does not include the newly created story files for Epics 2–6, so the canonical planning set is split across `epics.md` and `_bmad-output/implementation-artifacts/`.
- Warning: PRD terminology should still be normalized to the canonical UX category vocabulary to reduce future documentation drift.
- Warning: Some qualitative expectations remain only loosely operationalized at the PRD level even though the new story files improve downstream implementation clarity.

## Epic Quality Review

### 🔴 Critical Violations

- The canonical epic document is still incomplete. `epics.md` itself only contains full story decomposition for Epic 1. Although new story files now exist for Epics 2–6 in `_bmad-output/implementation-artifacts/`, the primary planning artifact remains structurally incomplete if read on its own.

### 🟠 Major Issues

- The planning set is now split across two locations: summary-level epic coverage in `epics.md` and story-level decomposition in implementation artifact files. This is workable, but it increases coordination risk and makes the canonical source of truth ambiguous.
- Story 1.2 remains a technical foundation story rather than a strongly user-valued story, so the original quality concern still stands for Epic 1.
- Because the epics master document was not backfilled, dependency validation across the whole plan is improved but not perfectly visible in one place.
- Some story acceptance criteria across the newly created files remain qualitative in places, especially around calmness, trust-preserving tone, and continuity, though this is no longer materially worse than the rest of the planning set.

### 🟡 Minor Concerns

- The implementation artifact story set is comprehensive, but naming and organization now depend on file conventions rather than a single integrated roadmap document.
- A few areas may still need later refinement rather than missing decomposition, such as exact search/filter treatment in Epic 2, draft persistence depth in Epic 3, and future-facing learning controls in Epic 4.

### Best Practices Compliance Summary

- Epic delivers user value: Mostly yes
- Epic can function independently: Mostly yes
- Stories appropriately sized: Mostly yes
- No forward dependencies: No major forward-dependency defect identified in the new story set
- Database tables created when needed: Still not fully verifiable from planning artifacts alone
- Clear acceptance criteria: Generally yes
- Traceability to FRs maintained: Yes

### Recommendations

1. Backfill `epics.md` so Epics 2–6 include the newly created stories or at minimum reference them explicitly.
2. Treat the implementation artifact story files as the operational source of truth until the master epics document is updated.
3. Revisit Story 1.2 later if you want stricter adherence to user-value-first story rules.
4. Normalize PRD terminology and canonical category naming to reduce future planning drift.
5. After consolidating the master plan artifacts, proceed into implementation using the new story files.

## Summary and Recommendations

### Overall Readiness Status

NEEDS WORK

### Critical Issues Requiring Immediate Action

- The original blocking issue around missing story decomposition for Epics 2–6 has been materially resolved through newly created story files.
- However, the canonical epic planning document (`epics.md`) has not been updated to include those new decompositions, so the planning source of truth is still split.
- Story 1.2 remains a technical foundation story and still weakens strict adherence to user-value-first epic/story quality standards.

### Recommended Next Steps

1. Consolidate the planning artifacts by backfilling `epics.md` with the newly created Epic 2–6 story set or by explicitly linking out to those story files from the master epic document.
2. Use the implementation-artifact story files as the operational implementation source of truth in the meantime.
3. Re-run a light readiness check after the master epic artifact is consolidated so the planning corpus is structurally clean.
4. Optionally revise Story 1.2 and normalize PRD category terminology to further tighten quality, but these are now secondary concerns rather than primary blockers.

### Final Note

This refreshed assessment shows major progress. Functional requirement coverage remains 100%, UX and architecture are still broadly aligned, and the previously missing story decomposition for Epics 2–6 now exists. The remaining issue is primarily artifact consolidation rather than lack of planning depth. In practical terms, the project is much closer to implementation readiness, but the planning set is not yet fully clean because the canonical epics document has not been brought into sync with the newly created story files.

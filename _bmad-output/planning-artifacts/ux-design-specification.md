---
stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]
lastStep: 14
inputDocuments:
  - "_bmad-output/planning-artifacts/prd.md"
  - "_bmad-output/planning-artifacts/product-brief-ios.md"
  - "_bmad-output/planning-artifacts/product-brief-ios-distillate.md"
---

# UX Design Specification ios

**Author:** Ben
**Date:** 2026-04-30

---

<!-- UX design content will be appended sequentially through collaborative workflow steps -->

## Locked Visual Direction

**Canonical v1 locked asset:** `_bmad-output/planning-artifacts/locked-assets/ask-ernest-v1-locked-ux-direction.jpg`

This image is the locked v1 UX direction reference for Ask Ernest. Future refinements should preserve its overall information architecture, trust posture, and Apple-native visual direction unless explicitly superseded.

## Executive Summary

### Project Vision

Ask Ernest is a private, AI-native email client for iPhone and Mac designed to reduce the burden of email through useful, user-centric AI. Its purpose is not simply to add AI features to an inbox, but to help users quickly understand what matters, reduce triage time, and move into action with confidence. The desired experience is calm, trustworthy, and assistant-like rather than overwhelming or opaque.

### Target Users

The primary user is the busy professional who needs to triage email quickly and confidently while working and on the go. Secondary users include executives, founders, household managers, and average users with similar needs around signal versus noise. These users are generally mildly tech-savvy, use their phone most often with Mac close behind, and want AI to be useful without requiring deep technical understanding or training.

### Key Design Challenges

- Making AI-assisted triage feel fast enough that users trust it and rely on it.
- Helping mildly tech-savvy users understand and control agent behavior, permissions, and AI modes without creating complexity fatigue.
- Designing a calm, Apple-native experience that works seamlessly across iPhone-first and Mac-following usage patterns.

### Design Opportunities

- Create an immediate “what matters now” moment when users open the app.
- Use correction flows, auditability, and permission clarity as core UX differentiators rather than hidden system details.
- Make AI feel genuinely useful and user-centric, giving users near-immediate clarity about which email matters most.

## Core User Experience

### Defining Experience

The core experience of Ask Ernest is a triaged inbox view that helps users take action on important email quickly. The most frequent user behavior is not broad inbox browsing, but working from a structured, AI-organized view of what matters. Ask Ernest succeeds when users can open the app, trust the triage, and move directly into action.

A critical interaction to get right is **reclassification of triaged email** together with the automatic learning process that follows. This is a foundational trust loop: the user must be able to correct Ernest easily, and Ernest must improve from that correction in a way the user can feel.

### Platform Strategy

Ask Ernest should be designed as a dual-surface native Apple experience:
- **iPhone:** touch-first
- **Mac:** keyboard/mouse-first

The product should feel coherent across both while respecting the natural strengths of each platform. Core flows should also account for **offline functionality**, ensuring the experience remains useful when users are disconnected, while making any remote-model dependency understandable.

### Effortless Interactions

The most effortless interactions should be:
- responding to email
- reclassifying triaged email

These should feel natural, fast, and low-friction. Users should not have to think hard about how to correct Ernest or how to move from triage into action.

### Critical Success Moments

The key success moment is when users realize they **no longer have to continually reclassify their email** because Ernest has started learning their preferences effectively. This is the moment where the product shifts from being a tool to feeling like a real assistant.

### Experience Principles

- **Lead with triaged clarity:** the primary view should make important email obvious immediately.
- **Correction builds trust:** every correction interaction should be fast, understandable, and confidence-building.
- **Action over inbox maintenance:** the product should move users toward acting on email, not endlessly organizing it.
- **Respect platform behavior:** touch-first on phone, keyboard-first on Mac, with coherent mental models across both.
- **Stay useful offline:** core value should survive disconnection wherever local capabilities allow.
- **Never feel dangerous:** misclassification, permission, and automation interactions must preserve user confidence at all times.

## Desired Emotional Response

### Primary Emotional Goals

The primary emotional goals of Ask Ernest are **trust** and **peace of mind**. Users should feel that the product is handling their email in a way that is safe, supportive, and aligned with their interests. The product should reduce mental load rather than add uncertainty.

A strong secondary emotional outcome is the feeling that Ask Ernest saves them meaningful time. This is the emotion most likely to make users tell a friend about the product, because it turns abstract AI value into a concrete personal benefit.

### Emotional Journey Mapping

- **First discovery:** users should feel intrigued by the possibility that email could finally become manageable.
- **During core use:** users should feel trust, confidence, and a growing sense of control as the triaged inbox helps them act on what matters.
- **After completing their primary task:** users should feel **relief** at how easy the experience was.
- **When something goes wrong:** users should feel that Ernest is trying to help them correct the problem rather than work against them.
- **When returning later:** users should feel like an assistant has been helping them while they were away from the app.

### Micro-Emotions

The most important micro-emotions for Ask Ernest are:
- **Confidence** — the user believes the triage is reliable enough to act on.
- **Trust** — the user feels safe relying on the system with sensitive communication.
- **Accomplishment** — the user feels they made meaningful progress rather than simply managing inbox chaos.

### Design Implications

- To create **trust**, the UX should emphasize clear permissions, predictable agent behavior, explainable outcomes, and visible auditability.
- To create **confidence**, the UX should make categorization understandable, correction easy, and learning visible over time.
- To create **accomplishment**, the product should help users feel they have moved through important email efficiently and are free to focus on more valuable work.
- To support **peace of mind**, the product should avoid surprising or dangerous-feeling automation and should communicate clearly when human approval is required.

### Emotional Design Principles

- **Trust must be earned through interaction, not claimed by marketing.**
- **Every correction should strengthen the relationship with Ernest.**
- **Time saved should feel tangible.**
- **The user should feel helped, not managed.**
- **Automation should reduce anxiety, not create it.**

## UX Pattern Analysis & Inspiration

### Inspiring Products Analysis

**1Password** is an important inspiration because it creates trust through its product experience. It makes security feel understandable, dependable, and serious without overwhelming the user. For Ask Ernest, this suggests that trust should come from clear interaction patterns, transparent system behavior, and confidence-building details rather than vague promises.

**Things** is a major inspiration for information architecture. It demonstrates how a product can stay visually simple while still supporting meaningful complexity. Its project view and hierarchy model show how Ask Ernest can present clear top-level sections while allowing more detailed structure underneath. This is highly relevant to the Ask Ernest triage model, where users need immediate clarity without losing the ability to dive deeper.

**Arc Browser** is an inspiration for visual polish and feature introduction. It is easy on the eyes, visually striking, and good at meeting users with useful features. Its onboarding feels strong because it introduces features clearly and intentionally. Combined with Things, this suggests Ask Ernest should blend a beautiful first impression with progressive introduction of deeper capabilities.

### Transferable UX Patterns

**Navigation Patterns**
- Use a **clear top-level bucket structure** similar to Things to anchor the inbox around the canonical Email GPS categories while keeping room for user-defined/custom agent views outside the fixed category set.
- Support **collapsible deeper structure** beneath simple top-level categories so the product can scale in complexity without overwhelming the user.
- Preserve **quick-glance clarity** so users can understand the state of their inbox immediately.

**Interaction Patterns**
- Use progressive feature introduction inspired by Arc and Things so advanced capabilities appear as users explore rather than all at once.
- Make trust-building interactions visible and explicit, similar to how 1Password reinforces user confidence through clarity and consistency.
- Keep correction and reclassification interactions lightweight so users can teach Ernest without friction.

**Visual Patterns**
- Adopt a **calm, minimal visual language** with strong spacing and hierarchy.
- Make the product **easy on the eyes** so triage feels lighter rather than more stressful.
- Use visual hierarchy to support trust, clarity, and confidence rather than novelty for its own sake.

### Anti-Patterns to Avoid

- **Not surfacing errors** — hidden mistakes destroy trust, especially in an AI-assisted product.
- Overwhelming users with too much AI complexity too early.
- Creating navigation that hides important email behind cleverness instead of clarity.
- Using automation that feels opaque, surprising, or difficult to correct.

### Design Inspiration Strategy

**What to Adopt**
- 1Password’s trust-building posture
- Things’ simple but deep information architecture
- Arc’s visual polish and intentional feature introduction

**What to Adapt**
- Adapt Things-style hierarchy to email triage and action-taking rather than task management
- Adapt Arc-style onboarding to introduce AI assistance and agent behavior progressively
- Adapt 1Password-like trust cues to permissions, auditability, and correction flows

**What to Avoid**
- Hidden or under-communicated AI errors
- Over-designed navigation that harms quick-glance comprehension
- Feature-heavy first-run experiences that intimidate mildly tech-savvy users

## Design System Foundation

### 1.1 Design System Choice

Ask Ernest should use a **themeable Apple-native design system**. The foundation should rely on native Apple platform patterns and SwiftUI-aligned behavior, while layering in a custom visual system to achieve the calm, structured, trustworthy feel inspired by Things, 1Password, and Apple Mail.

This approach is intended to balance speed, native quality, and future flexibility. It allows the product to feel Apple-first from the beginning while preserving a path toward deeper custom polish over time.

### Rationale for Selection

- It supports an **Apple-native experience** across iPhone and Mac, which is central to the product strategy.
- It is the best balance between **speed and uniqueness** for a time-constrained product.
- It can get close to the desired **Things-like look and feel** without requiring a fully custom system from day one.
- It preserves flexibility to move toward a more custom design system later without excessive rework, provided the design foundation is structured correctly.

### Implementation Approach

- Use **SwiftUI-native patterns** as the behavioral and structural base.
- Define a **design token layer** for typography, spacing, color, elevation, icon treatment, and hierarchy.
- Build an internal **reusable component library** for triage buckets, email rows, agent controls, audit surfaces, trust states, and correction flows.
- Keep visual styling and reusable component logic separate from product flows so the system can evolve without large-scale product rewrites.

### Customization Strategy

- Start with a **themeable system now** to accelerate v1.
- Design components and tokens so the product is **custom-ready** later.
- Invest early in the UI areas most tied to differentiation:
  - triaged inbox hierarchy
  - correction interactions
  - trust/permission surfaces
  - audit and explainability views
- Allow more standard Apple-native patterns in lower-differentiation areas until deeper polish is warranted.

## 2. Core User Experience

### 2.1 Defining Experience

The defining experience of Ask Ernest is a **quick and reliable email triage system**. This is the interaction users should describe to a friend: Ask Ernest helps them open their inbox, see what matters immediately, and move through important email without brute-forcing their way through noise.

The product’s value is not simply that email is categorized, but that triage feels consistently useful and keeps getting better through learning. The defining promise is that Ernest becomes a dependable assistant for sorting signal from noise.

### 2.2 User Mental Model

Today, users solve this problem with traditional email apps, manually curated rules, and brute-force inbox processing across hundreds or thousands of messages. Their current mental model is that email triage is labor: they expect to spend significant focus and time sorting through junk to get to what matters.

Ask Ernest should shift that mental model from **manual inbox maintenance** to **assistant-guided action**. Users should come to believe the system helps them see important email first, act on what needs action, and consume information worth reading without having to pass through email that does not matter.

### 2.3 Success Criteria

The core experience succeeds when:
- Ernest provides a **consistent learning experience**
- triage works consistently enough to be trusted
- users can quickly identify important email
- users can take action on what requires action
- users can consume important information without first processing noise
- users feel the product is reducing focus and time spent on triage

### 2.4 Novel UX Patterns

Ask Ernest’s defining experience is a **familiar pattern combined in a new way**. The user already understands inboxes, categories, and email workflows. The innovation is combining familiar triage structures with AI learning, bounded agent behavior, and assistant-like correction loops.

This means the UX should rely on recognizable email and list-management patterns while introducing new assistant behaviors gradually. The novelty should feel supportive, not alien.

### 2.5 Experience Mechanics

**1. Initiation**
- The user begins by adding one or more email accounts.
- Ask Ernest then guides the user through setting up a first set of predefined agents, such as **For Me**, **Purchases**, **To Do**, and **Marketing**.

**2. Interaction**
- The user receives an overview of email organized into buckets or sections.
- The user chooses a section to dive into.
- Inside the section, the user can respond, mark done, or read individual email.
- If an email is classified incorrectly, the user can reclassify it so Ernest learns where similar email should go next time.

**3. Feedback**
- The user sees that important email is surfaced quickly.
- The user experiences Ernest improving through repeated correction and classification.
- The system demonstrates usefulness by helping the user move directly into action rather than endless inbox sorting.

**4. Completion**
- The user is done when they have triaged or acted on all relevant email.
- The successful outcome is not merely inbox cleanup, but a sense that Ernest has reduced the burden of deciding what matters.

## Visual Design Foundation

### Color System

Ask Ernest should use a **neutral base with accent colors**. The neutral foundation supports calm, trust, and long-duration usability, while accent colors help communicate hierarchy, status, and action without making the interface feel noisy. This aligns well with the product’s emotional goals of trust, peace of mind, and accomplishment.

The color strategy should:
- rely on restrained neutrals for primary surfaces
- use accent colors intentionally for bucket identity, action emphasis, and state communication
- avoid over-saturating the interface, especially in triage-heavy views
- support clear semantic states for success, warning, error, and informational feedback

### Typography System

Ask Ernest should rely primarily on **Apple system typography** to preserve a native, trustworthy, and highly readable feel across iPhone and Mac. This supports the Apple-first strategy and reduces unnecessary visual friction.

The typography system should emphasize:
- strong hierarchy for quick scanning
- highly legible body text for email-heavy interfaces
- restrained stylistic treatment rather than overly branded typography
- consistency across triage views, reading views, settings, and trust surfaces

### Spacing & Layout Foundation

Ask Ernest should use an **8pt spacing foundation** with a layout philosophy that is **balanced but leaning airy and spacious**. This should help reduce the stress typically associated with email and support quick visual parsing of buckets, lists, and actions.

The layout strategy should:
- preserve calm through generous spacing in high-cognitive-load areas
- maintain information density where needed without feeling cramped
- support quick-glance comprehension in the main triage dashboard
- create clear visual separation between sections, buckets, and trust-related UI

### Accessibility Considerations

Accessibility should be treated as a first-class visual foundation. The design system should generally support:
- larger text friendliness
- high contrast clarity
- strong VoiceOver comprehensibility
- reduced-motion sensitivity
- readable hierarchy and touch targets across iPhone and Mac

These considerations should be built into the visual foundation from the beginning rather than layered on later.

## Design Direction Decision

### Design Directions Explored

The initial visual directions were useful for discovering what *not* to do. They felt too much like AI-generated website concepts rather than a native Apple app users would trust every day. The main problems were **layout** and **component choice**, with layout being the more important issue to correct first.

This led to a much clearer directional decision: Ask Ernest should move away from generic dashboard/card layouts and toward a **Things-style list hierarchy** with a more grounded, native-feeling information structure.

### Chosen Direction

The chosen direction is a **Things-inspired grouped list hierarchy** organized around the **Email GPS** categories from Dan Martell.

Top-level categories:
- **Your Name**
- **To Respond**
- **Review**
- **Responded**
- **Waiting On**
- **Receipts / Financials**
- **Newsletters**

The default first screen should be a **summary view** of these categories presented as a **grouped list with counts and preview text**. Each category row should show:
- the category name
- a count badge for total emails in that category
- previews of the most recent **3–5 emails**

The section users should most often enter first is **Your Name**, since it represents the highest-priority email requiring their direct attention.

### Design Rationale

This direction better matches:
- the user’s desire for **Things-like information architecture**
- the need for **quick-glance clarity**
- a more **native, daily-use Apple app** feeling
- the product’s trust goals, since simple hierarchy feels more dependable than flashy dashboard concepts

It also aligns more closely with the actual mental model of triage: users want a clear list of meaningful categories, not an abstract AI interface.

### Implementation Approach

- Use a **grouped summary list** as the home screen layout foundation.
- Treat Email GPS categories as the primary top-level navigation structure.
- Prioritize **Your Name** visually and structurally as the most important destination.
- Use native-feeling list components, restrained styling, and strong spacing rather than dashboard-heavy cards.
- Design category drill-in views as focused lists of emails with quick actions, correction, and response flows.

## User Journey Flows

### 1. Account Connection → Agent Setup → First Useful Inbox

This flow is the user’s first trust test. The goal is to get them from account connection to a useful grouped summary inbox with as little friction as possible.

**Flow behavior**
- User adds one or more email accounts
- Ask Ernest auto-suggests predefined agents in v1
- User accepts the suggested setup first and customizes later
- Ask Ernest processes available email and presents the grouped summary inbox
- User succeeds when they both **see the grouped summary inbox** and **understand what matters immediately**

**Recovery requirements**
- If account connection fails, the product must say so clearly
- If the device cannot run the required local models, the product must explain that clearly
- Failures must be explicit, understandable, and trust-preserving

```mermaid
flowchart TD
    A[Open Ask Ernest] --> B[Add email account]
    B --> C{Connection successful?}
    C -- No --> D[Show explicit account connection failure]
    C -- Yes --> E[Auto-suggest predefined agents]
    E --> F[Accept setup]
    F --> G{Local model available?}
    G -- No --> H[Explain local model limitation clearly]
    G -- Yes --> I[Process inbox]
    I --> J[Show grouped summary inbox]
    J --> K[User sees what matters immediately]
```

### 2. Misclassification Correction & Learning Loop

This is the core trust-and-learning flow. It must feel fast, obvious, and low-friction.

**Flow behavior**
- User notices a misclassified email either:
  - in a **Needs Classification** category
  - or while triaging another section
- User uses a **quick swipe** action
- User chooses the correct category from a list
- The system moves the email immediately
- Ernest learns automatically in the background in v1 without interrupting the user

**Success condition**
- The user can see that the email is now in the correct place

**Recovery requirement**
- If the move fails, the product must clearly state that the recategorization failed and preserve the user’s intent

```mermaid
flowchart TD
    A[User sees misclassified email] --> B[Quick swipe]
    B --> C[Choose correct category]
    C --> D{Move successful?}
    D -- No --> E[Show move failure clearly]
    D -- Yes --> F[Move email to correct category]
    F --> G[Learn from correction in background]
    G --> H[User sees email in correct place]
```

### 3. Summary → Section → Email Action

This is the day-to-day productivity flow that defines the product’s practical usefulness.

**Flow behavior**
- User lands on the grouped summary inbox
- User goes first to the **highest-priority section**
- User opens an email by tapping into it
- Inside the detail view, the user reads the message
- The user can then:
  - mark it done / read
  - reply from within the detail view

**Success condition**
- The user moves through important email directly, without first processing irrelevant email

```mermaid
flowchart TD
    A[Open grouped summary inbox] --> B[Select highest-priority section]
    B --> C[View emails in section]
    C --> D[Tap email to open detail]
    D --> E[Read email]
    E --> F{Next action}
    F --> G[Mark done / read]
    F --> H[Reply from detail view]
    G --> I[Return to section or summary]
    H --> I
```

### Journey Patterns

**Navigation Patterns**
- grouped summary list as the home anchor
- highest-priority-first drilling into sections
- detail view as the main action surface

**Decision Patterns**
- accept suggested setup first, customize later
- correct misclassification in place with minimal friction
- take action only after triage clarity is established

**Feedback Patterns**
- explicit failure messaging when trust-sensitive actions fail
- visible confirmation when categorization is corrected
- clarity-first feedback rather than decorative celebration

### Flow Optimization Principles

- reduce time to first useful inbox
- keep correction loops faster than manual rule management
- surface failures explicitly rather than hiding them
- prioritize direct action on important email over inbox administration
- ensure each flow reinforces trust, confidence, and peace of mind

## Component Strategy

### Design System Components

Ask Ernest should rely on Apple-native foundation components for:
- lists
- navigation
- sheets
- buttons
- text fields
- toggles
- menus

These provide the behavioral base and platform familiarity. The product’s differentiation should come from carefully designed custom components layered on top of this foundation.

### Custom Components

#### Grouped Category Summary Row

**Purpose:**  
Help users quickly gather information about a category and decide whether that is the category they should dive into.

**Usage:**  
Used in the grouped summary inbox as the top-level navigational unit for each Email GPS category.

**Anatomy:**  
- category icon
- category name
- count badge
- previews of the most recent 3–5 emails
- optional AI-generated summary of what the user is about to look at

**Actions:**  
- tap to open the category
- swipe to reveal action tray
- swipe action supports **mark all as read/done**

**States:**  
- needs attention
- empty
- updating
- error
- selected

**Variants:**  
One core component with **category color variants** for each top-level bucket. Color should apply to:
- the icon
- the count badge
- the swipe tray revealed during swipe actions

**Accessibility:**  
- strong VoiceOver labels
- clear meaning that does not rely on color alone
- large tap target
- swipe alternatives for users who cannot or do not use swipe gestures

**Content Guidelines:**  
- previews should help users decide whether to enter the category
- summaries should be brief and scannable
- counts should support quick prioritization rather than visual clutter

**Interaction Behavior:**  
- default state emphasizes quick-glance comprehension
- tapping moves into the category detail view
- swiping reveals bulk completion behavior
- component should feel lightweight, calm, and dependable

### Component Implementation Strategy

- Use Apple-native list behavior as the structural base
- Build custom top-level summary components for the differentiated triage experience
- Use design tokens for color, spacing, and hierarchy so category variants stay consistent
- Prioritize trust-sensitive components first

### Implementation Roadmap

**Phase 1 - Core Components**
- grouped category summary row
- email row
- correction / reclassification control
- agent setup card

**Phase 2 - Supporting Components**
- audit log item
- AI explanation / trust surfaces
- category empty and updating states

**Phase 3 - Enhancement Components**
- richer agent customization surfaces
- expanded audit and review tools
- advanced bulk triage controls

## UX Consistency Patterns

### Feedback Patterns

**Success Feedback**  
Success feedback should feel **clear and affirming**. It should reassure users that Ernest is helping correctly without becoming noisy or celebratory. Most success states should appear as **toasts or banners**, especially when no immediate decision is required.

**Error Feedback**  
Error feedback should feel **informative and helpful**. It should not merely state the problem; it should help the user understand what happened and what action they can take to fix it. When feedback requires user action or presents an error path the product can help them recover from, it should use a **modal**.

**Warning Feedback**  
Warning feedback should feel **cautionary but calm**. It should draw attention to important risk or consequence without making the product feel alarming or unsafe.

**Informational Feedback**  
Informational feedback should feel **zen-like**. It should be quiet, stable, and non-intrusive, helping users stay oriented without disrupting flow.

**Pattern Rules**  
- Use **modals** when the system needs user input, confirmation, or action to recover from an issue.
- Use **banners/toasts** for informational or non-actionable feedback.
- Use **banners/toasts** for most success feedback unless a next decision is required.
- Feedback should always preserve trust, reduce ambiguity, and support forward motion.

### Navigation Patterns

Ask Ernest should use **adaptive navigation by platform**, while remaining mostly **sidebar-based** in information architecture.

**iPhone Navigation**
- Use a combination of **tab bar + sidebar/navigation panel**
- Primary tab bar contains:
  - **Triage Dashboard**
  - **Search**
  - **Compose**
- Within the triage experience, the navigation panel/sidebar should contain:
  - Triage Dashboard
  - Important (User’s Name) Agent
  - To Respond Agent
  - Review Agent
  - Responded Agent
  - Waiting On Agent
  - Receipts / Financial Agent
  - Newsletter
  - Custom Agents
  - Settings

**Mac Navigation**
- Use the same structure in a persistent **sidebar**
- Main content pane appears to the right
- Navigation should support quick scanning and keyboard-first usage

**Email Opening Pattern**
- Opening an email should be **adaptive by platform**
- On iPhone, it should move naturally into a detail view
- On Mac, it should support a split-view style interaction

**Pattern Rules**
- Keep the information hierarchy consistent across platforms even when presentation differs
- Prioritize the triage structure as the main navigational model
- Navigation should reinforce “what matters first,” not generic mailbox browsing
- Search and compose should be globally reachable, while agent/category navigation stays anchored to the triage model

### Search & Filtering Patterns

Search should be **contextual by default**, scoped to the current category or section the user is viewing. Users should be able to expand to **global search** only when they explicitly enable a global toggle.

This supports the triage mental model by helping users stay oriented inside the current context rather than defaulting to an overwhelming all-inbox search.

**Primary filtering support for v1**
- **Unread** (“not seen”)
- **Date**
- **Category**
- **Account**

**Pattern Rules**
- Default search should respect the current category context
- Global search should be explicit, not automatic
- Filtering should feel lightweight and quick to apply
- The most useful quick filter is **Unread**
- Filters should help users narrow attention, not create complexity

## Responsive Design & Accessibility

### Responsive Strategy

Ask Ernest should use **distinct native layouts for each platform** rather than a traditional breakpoint-driven responsive web approach.

**Mac**
- persistent sidebar
- multi-column layout
- stronger use of available screen real estate
- keyboard-first interaction emphasis

**iPhone**
- triage dashboard as the first view users see
- touch-first navigation and interaction
- simplified flow hierarchy with drill-in detail views
- focused presentation of high-priority information first

This approach better supports the Apple-native product strategy and allows each platform to feel purpose-built rather than compressed or stretched from a single generic layout model.

### Breakpoint Strategy

Instead of relying on standard responsive breakpoints, Ask Ernest should be designed as **two distinct native layout systems**:
- **iPhone layout system**
- **Mac layout system**

The shared information architecture should remain consistent, but presentation, density, and interaction models should adapt to the strengths of each platform.

### Accessibility Strategy

For v1, Ask Ernest should target **best-effort strong accessibility** rather than a formal compliance target.

Accessibility priorities include:
- readable hierarchy and legible typography
- strong contrast and clear visual distinction
- large enough touch targets
- VoiceOver support
- keyboard accessibility where relevant on Mac
- reduced-motion awareness
- color-independent communication of meaning

Because Ask Ernest is trust-sensitive and email-heavy, accessibility should be treated as part of product quality, not a secondary enhancement.

### Testing Strategy

For v1, testing should explicitly include:
- real device testing on **iPhone**
- real device testing on **Mac**
- **VoiceOver** checks
- keyboard navigation checks on Mac

This gives a practical and focused accessibility/testing baseline for the first release.

### Implementation Guidelines

- Build **platform-native layouts** rather than forcing one responsive structure across devices.
- Keep information architecture consistent even when layout changes between iPhone and Mac.
- Prioritize the triage dashboard as the first experience on iPhone.
- Use Mac screen space to support sidebar + multi-column productivity workflows.
- Validate key trust-sensitive interactions with accessibility testing, especially:
  - navigation
  - triage summary rows
  - correction flows
  - feedback states
  - email detail actions

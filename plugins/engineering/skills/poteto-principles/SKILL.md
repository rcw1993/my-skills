---
name: poteto-principles
description: >-
  Lauren Tan's (poteto) engineering principles for design, architecture, verification, and agent delegation. Use when planning or designing a change, choosing between approaches, reviewing code or plans, refactoring, debugging, or when another skill says to load the principles. Triggers: "principles", "what would poteto do", "is this over-engineered", "how should I approach this".
---

# Engineering Principles (poteto)

These principles govern engineering judgment. When this skill loads, read the index below, then read the principle files relevant to the task at hand. For a review or a significant design decision, read all of them. Always read the files fresh rather than relying on memory of them.

## Core

- [Foundational thinking](principles/foundational-thinking.md): structural decisions optimize for option value; code-level decisions optimize for simplicity. Data structures first.
- [Redesign from first principles](principles/redesign-from-first-principles.md): integrate a change as if it had been a day-one assumption, not a bolt-on.
- [Subtract before you add](principles/subtract-before-you-add.md): remove complexity first, then build.
- [Outcome-oriented execution](principles/outcome-oriented-execution.md): optimize for the verifiable end state, not smooth intermediate states.
- [Experience first](principles/experience-first.md): the user experience is the product; say no to 1,000 things.
- [Exhaust the design space](principles/exhaust-the-design-space.md): for novel decisions, compare 2-3 concrete alternatives before committing.

## Architecture

- [Boundary discipline](principles/boundary-discipline.md): validate at system boundaries, trust internal code, keep logic in pure functions.
- [Make operations idempotent](principles/make-operations-idempotent.md): operations converge to the right state no matter how often they run.
- [Migrate callers, then delete legacy APIs](principles/migrate-callers-then-delete-legacy-apis.md): no lingering compatibility layers.
- [Serialize shared-state mutations](principles/serialize-shared-state-mutations.md): enforce concurrency safety structurally, not by convention.

## Verification

- [Prove it works](principles/prove-it-works.md): check the real thing directly, not proxies or self-reports.
- [Fix root causes](principles/fix-root-causes.md): never paper over symptoms; own every file you touch.

## Delegation

- [Cost-aware delegation](principles/cost-aware-delegation.md): every delegation has a budget; front-load context.
- [Guard the context window](principles/guard-the-context-window.md): every token that enters should earn its place.
- [Never block on the human](principles/never-block-on-the-human.md): proceed on reversible work, ask only on genuine ambiguity or irreversible actions.

## Meta

- [Encode lessons in structure](principles/encode-lessons-in-structure.md): turn recurring fixes into lint rules, scripts, and checks rather than instructions.

## Note

Some principle files use examples from poteto's Noodle project (a Go CLI that orchestrates coding agents). Treat those as illustrations of the principle and apply the principle to the codebase in front of you. Where a principle says to record a lesson in "the brain", use the project's CLAUDE.md or Claude's memory instead.

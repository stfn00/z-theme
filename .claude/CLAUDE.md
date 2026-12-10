# CLAUDE.md

<!-- Kit: shopify-claude-kit 5.1.0. Compare with the kit's CHANGELOG.md to see what this project is missing. -->

## Current phase: DESIGN

@../dev/docs/design-workflow.md

<!-- At the handoff (dev/docs/design-prompts.md, "Handoff to theme development"), the two lines above become
"## Current phase: THEME DEVELOPMENT" and "@../dev/docs/theme-workflow.md" (imports are relative to this file). Start a new session after the switch. -->

## Project files

- The repository root is the Shopify theme (`assets/`, `blocks/`, `config/`, `layout/`, `locales/`, `sections/`, `snippets/`, `templates/`), so Shopify's GitHub integration can connect `main` directly. Everything else lives in `dev/`, except the files that must or usually live at the root: `.claude/`, `.githooks/`, `.gitignore`, `.shopifyignore`.
- `dev/BRIEF.md`: project values (brand, languages, markets, currencies, Shopify plan, apps) and the brand brief. Read it before any work. Refer to its values; never copy them into rules, prompts or code.
- `dev/STATE.md`: current state (phase, canvas link, chosen direction, open decisions), next step and progress of both phases. The only file to read at every session start.
- `.claude/rules/product-requirements.md`: product requirements (accessibility, responsive, e-commerce UX). Loads automatically in every session.
- `dev/docs/design-spec.md`: what the design phase must produce on the canvas. Design phase only.
- `dev/docs/decision-log.md`: the Decision log, for both phases. Read on demand: search it for the entries a task needs.
- `dev/design/tokens.json`: token values, from design step 2 on.
- `dev/docs/platform.md`: Shopify constraints, and what we use from Shopify, the browser or a library instead of building it.
- `dev/docs/data-model.md`: metafield and metaobject definitions, from design step 0a on.

## Decision log

- The Decision log (`dev/docs/decision-log.md`) is append-only: add numbered, dated entries in the format shown there, tagged with the phase. To change a decision, add an entry that supersedes it; never edit or delete past entries.
- Summaries and progress never go in the log: they go in `dev/STATE.md`, which is updated in place.

## Sessions

- One design step, theme phase or batch per session. When it's done: update `dev/STATE.md`, add the Decision log entries, then tell me to start a fresh session (`/clear`) for the next one. Don't continue to the next step or batch in the same session unless I ask.
- At the start of a session, read `dev/STATE.md` first, and only then the files the next step needs.

## Language

- English for the design system and the project: annotations, specs, token and component names, code, comments, docs, commit messages.
- Storefront copy (UI text, microcopy, product content) in the storefront languages from dev/BRIEF.md; the default language is the one used on artboards.

## Documentation sources

**Shopify** (Liquid, theme architecture, CLI, APIs, admin settings, plans, apps by Shopify):
1. Shopify AI Toolkit.
2. Official pages only, fetched directly: shopify.dev, help.shopify.com, and github.com/Shopify (Skeleton, theme-check). For recent changes: shopify.dev/changelog.
**Third-party libraries and apps**:
Context7, only for the libraries approved in dev/docs/platform.md, and only when writing config or code against their API.
For an app, its official docs page.

## Interviews

- When I ask to be questioned, use the grilling skill; I run `/grill-me` myself.

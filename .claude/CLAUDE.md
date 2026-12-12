# CLAUDE.md

<!-- Kit: shopify-claude-kit 6.2.0. Compare with the kit's CHANGELOG.md to see what this project is missing. -->

## Current phase: DESIGN

@../dev/docs/design-workflow.md

<!-- With a brand phase ("Branding" in dev/BRIEF.md is "keep name" or "from naming"), the project starts in the brand phase:
before the first commit, the two lines above become "## Current phase: BRAND" and "@../dev/docs/brand-workflow.md", and "Phase" in dev/STATE.md becomes brand.
In a project already in design, this switch happens on the branch of brand step 0 (dev/docs/brand-prompts.md, "A project already in design").
At the brand handoff (dev/docs/brand-prompts.md, "Handoff to design") they go back to DESIGN and design-workflow.md.
At the design handoff (dev/docs/design-prompts.md, "Handoff to theme development") they become
"## Current phase: THEME DEVELOPMENT" and "@../dev/docs/theme-workflow.md" (imports are relative to this file). Start a new session after each switch. -->

## Project files

- The repository root is the Shopify theme (`assets/`, `blocks/`, `config/`, `layout/`, `locales/`, `sections/`, `snippets/`, `templates/`), so Shopify's GitHub integration can connect `main` directly. Everything else lives in `dev/`, except the files that must or usually live at the root: `.claude/`, `.githooks/`, `.gitignore`, `.shopifyignore`.
- `dev/BRIEF.md`: project values (brand, languages, markets, currencies, Shopify plan, apps) and the brand brief. Read it before any work. Refer to its values; never copy them into rules, prompts or code.
- `dev/STATE.md`: current state (phase, canvas links, chosen directions, open decisions), next step and progress of every phase. The only file to read at every session start.
- `.claude/rules/product-requirements.md`: product requirements (accessibility, responsive, e-commerce UX). Loads automatically in every session.
- `dev/docs/brand-spec.md`: what the brand phase must produce. Brand phase only.
- `dev/brand/identity.md`, `dev/brand/logo/` and the brand canvas: the brand identity, from the brand phase (only with a brand phase). `dev/brand/naming.md`: the naming study ("from naming" only).
- `dev/docs/design-spec.md`: what the design phase must produce on the canvas. Design phase only.
- `dev/docs/decision-log.md`: the Decision log, for all phases. Read on demand: search it for the entries a task needs.
- `dev/design/tokens.json`: token values, from design step 2 on.
- `dev/docs/platform.md`: Shopify constraints, and what we use from Shopify, the browser or a library instead of building it.
- `dev/docs/data-model.md`: metafield and metaobject definitions, from design step 0a on.

## Decision log

- The Decision log (`dev/docs/decision-log.md`) is append-only: add numbered, dated entries in the format shown there, tagged with the phase. To change a decision, add an entry that supersedes it; never edit or delete past entries.
- Summaries and progress never go in the log: they go in `dev/STATE.md`, which is updated in place.

## Sessions

- One brand step, design step, theme phase or batch per session. When it's done: update `dev/STATE.md`, add the Decision log entries and commit; at the end of a step, also close its branch (see "Closing a step" below). Then tell me to start a fresh session (`/clear`) for the next one. Don't continue to the next step or batch in the same session unless I ask.
- At the start of a session, read `dev/STATE.md` first, and only then the files the next step needs.

## Git

Every step has its own branch, pushed and merged into `main` when the step is done. A step is a brand step or a design step (their handoffs included) or a theme phase ("Before you start" and the final review included); all batches of a step share its branch.

**Branches**
- `main` is always stable and only receives merges of finished steps. Never commit on it directly.
- Before changing any file in a step, check that `git status` is clean, then create the step's branch from an up-to-date `main`: `git switch main`, `git pull --ff-only`, `git switch -c <branch>`. When a session continues a step (its next batch), switch to the step's existing branch instead.
- Names: `brand-<step>-<topic>` (`brand-2-naming`, `brand-handoff`), `design-<step>-<topic>` (`design-0a-platform`, `design-3-atoms`, `design-handoff`) and `phase-<phase>-<topic>` (`phase-plan`, `phase-0-setup`, `phase-4b-commerce`, `phase-final-review`).

**Commits**
- Commit after each batch, and at the end of the step.
- Before committing, show me `git diff --stat` and a one-line summary, then commit without waiting. Stop and ask only if a check failed.
- Use Conventional Commits in English, e.g. `docs(design): add atoms batch 2`, `feat(atoms): add button snippet`, `fix(cart): keep focus in drawer`.
- Stage specific paths, never `git add -A` blindly. The pre-commit hook refuses commits while the theme folders, `dev/design/` or `dev/scripts/` have unstaged or untracked changes: commit them, or ask me what to do with them.
- Never commit `.env`, credentials or `.claude/settings.local.json`.

**Closing a step** (when the last prompt of the step in the prompts file is done)
1. Make the step's last commit, with `dev/STATE.md` (step marked done, "Next" updated) and the Decision log entries.
2. Push the branch: `git push -u origin <branch>`.
3. Summarize the step and ask me for the OK to merge it into `main`.
4. After my OK: `git switch main`, `git pull --ff-only`, `git merge --no-ff <branch>`, `git push origin main`. If the pull or the merge conflicts, stop and ask me.

**Never**
- Push anything other than the current step's branch, or push `main` without a merge I approved.
- Force anything: no `--force`, `-f` or `+` refspecs. Never delete branches on the remote.
- Rewrite history: rebase, `reset --hard`, amending a pushed commit.
- Bypass hooks (`--no-verify`, `-n`, `core.hooksPath`).
- Change git config or remotes.

`.claude/settings.json` and the hook in `.claude/hooks/` enforce these rules.

## Language

- English for the brand strategy, the design system and the project: annotations, specs, token and component names, code, comments, docs, commit messages.
- Names, taglines and brand copy examples in the storefront languages.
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

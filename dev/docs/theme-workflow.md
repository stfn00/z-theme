# Theme development workflow

- Before any work, read `dev/STATE.md` and dev/BRIEF.md. Product requirements and theme conventions load automatically from `.claude/rules/`. Search the Decision log (`dev/docs/decision-log.md`) for the entries the task needs.
- Take token values from `dev/design/tokens.json`.
- The visual reference is the design canvas (link in `dev/STATE.md`). Open the artboards you're implementing.
- **The design is frozen (v1.0).** Don't edit dev/BRIEF.md, `dev/docs/design-spec.md`, `.claude/rules/product-requirements.md`, `dev/design/tokens.json`, the canvas or, with a brand phase, `dev/brand/` and the brand canvas. Use the logo files in `dev/brand/logo/` as they are. In `dev/docs/decision-log.md`, only add `[theme]` entries. If the implementation needs a deviation:
  1. stop and propose it;
  2. once I approve, add it to the Decision log;
  3. only then implement it. If it changes a token, update `dev/design/tokens.json` first and run `node dev/scripts/validate-tokens.mjs`, then the canvas, then the code.
- The plan lives in `dev/docs/theme-prompts.md`; progress lives in `dev/STATE.md`. Update it after each batch and phase.

## Repository layout

- **The repository root is the Shopify theme**, based on Shopify's Skeleton theme: `assets/`, `blocks/`, `config/`, `layout/`, `locales/`, `sections/`, `snippets/`, `templates/`. Run every Shopify CLI command from the root with `--path .`.
- **Everything else lives in `dev/`:** `STATE.md`, `BRIEF.md`, `design/` (`tokens.json`), `docs/` (workflows, prompts, `design-spec.md`, `decision-log.md`, `platform.md`, `data-model.md`), `scripts/` (dev tools, never shipped), `package.json` (dev dependencies only; run npm with `--prefix dev`).
- **Only what must or usually lives at the root stays there:** `.claude/` (`CLAUDE.md`, path-scoped rules, permissions, hooks, project skills), `.githooks/` (git hooks), `.gitignore`, `.shopifyignore` (keeps `dev/`, `.claude/` and `.githooks/` out of the Shopify CLI), and any Skeleton config file that the CLI or theme check needs at the root (agreed in Phase 0). Never add other files or folders at the root: Shopify's GitHub integration connects only branches that match the default theme structure, with the theme folders at the root (no `src/` or `dist/`), and ignores the other folders, such as `dev/` and `.claude/`. Its docs don't say it reads `.shopifyignore`, which is for the Shopify CLI.

## Platform first

- Follow `dev/docs/platform.md`. Before building anything, use what Shopify or the browser already provides: `<dialog>`, Popover API, `<details>`, scroll-snap, the theme APIs.
- Don't add any runtime library or app without an approved entry in that file.

## Browser support

- Supported browsers are listed in `dev/docs/platform.md` (P6): Shopify's theme requirements, i.e. the latest 2–3 releases of each major browser plus the in-app browsers of the social platforms in dev/BRIEF.md.
- Before using a CSS or JavaScript feature, check that it's available in all supported releases (MDN or caniuse). If it isn't, add an `@supports` or feature-detection fallback that keeps browsing and purchase working. Purely visual enhancements may simply degrade.

## Git

The Git rules (one branch per phase, commits, closing a phase) are in `.claude/CLAUDE.md`. In this phase also:

- Once the store is connected through Shopify's GitHub integration, `main` is synced with a store theme, and Shopify commits the changes made in the theme editor to it: that's why `main` is pulled before every new branch and every merge. If `main` is connected to the published theme, pushing `main` publishes: say so when you ask me for the merge OK.
- A larger organism may get its own branch from the phase branch, e.g. `phase-4b-cart-drawer`, merged back into the phase branch.
- Commit after each component or batch, and only when it meets the Definition of done below. Stop and ask before committing a change that deviates from the design; an approved deviation goes in its own commit: `docs(design): …`.
- Before pushing the phase branch, run `/code-review` on it (see "Code review" below).
- `config/settings_data.json` and the JSON files in `templates/` also change from the theme editor. Pull before editing them, and if a merge conflicts on them, stop and ask me which version to keep.
- Never run `shopify theme push`, `publish` or `delete`.

The `.githooks/pre-commit` hook runs theme check, the token checks and the raw-values check on every commit.

## Theme conventions

- Conventions for theme files live in path-scoped rules that load automatically when you work on those files: `.claude/rules/theme-liquid.md` (Liquid, templates, settings, locales) and `.claude/rules/theme-css-js.md` (CSS, JavaScript). Phase 0 completes them.
- Product requirements (accessibility, responsive, e-commerce UX) are in `.claude/rules/product-requirements.md`, which is always loaded.

## Definition of done

- `shopify theme check --path .` is clean.
- The Shopify AI Toolkit has validated the Liquid.
- The token CSS is in sync with `dev/design/tokens.json`.
- The component is checked in the browser at 390 px and 1440 px against its artboard.

## Tools

**Always on**
- liquid-lsp, liquid-skills, typescript-lsp and security-guidance work automatically. typescript-lsp reports type errors in JavaScript files marked `// @ts-check` (P9).

**Motion** (only after the components are built)
- `find-animation-opportunities` → `animate` → `choreograph` → `animation-performance`.
- Values must match the motion tokens.

**Robustness**
- `break-ui` for worst-case data.
- `fix-layout-shift` for CLS.
- `mobile-native` for viewport and touch.

**Browser QA**
- chrome-devtools-mcp against the `shopify theme dev` preview.

**Code review**
- Before pushing a phase branch, run `/code-review` on it and report the findings. Fix the ones I approve, with the usual checks and commits.

**impeccable**
- Not used in the theme phase: it was used for `critique` during design only. Never run any impeccable command here; QA uses chrome-devtools-mcp, axe-core and Lighthouse (Phase 7).

## Design canvas

- There is a single canvas (link in `dev/STATE.md`).
- If an approved deviation needs a design update, edit that canvas. Never create a new canvas with `/design`.

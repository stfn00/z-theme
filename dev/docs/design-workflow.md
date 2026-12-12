# Design workflow

- Before any design work, read dev/BRIEF.md and dev/docs/design-spec.md and follow them: design-spec says what the canvas must contain. Product requirements (`.claude/rules/product-requirements.md`) load automatically. Search the Decision log (`dev/docs/decision-log.md`) for the entries the step needs.
- **With a brand phase** (the brand phase ran), the brand identity is frozen (v1.0): `dev/brand/identity.md`, `dev/brand/logo/` and the brand canvas (link in `dev/STATE.md`) are the source for palette, typography, imagery, logo and voice. Extend them for the UI (scales, semantic colors, shape language, density, motion); never redefine them. If the UI needs a brand change, stop and propose it; once I approve, log it, update `dev/brand/` first, then the brand canvas, then the design. Don't edit the brand canvas otherwise, and use the logo files as they are: the logo-design skill belongs to the brand phase.
- Output is `/design` artboards only. Do not write Liquid, theme files, production CSS or JavaScript, and do not pick frameworks. The only code allowed is the token validator in `dev/scripts/` (design step 2).
- When a decision changes (direction, tokens, rules), add an entry to the Decision log (`dev/docs/decision-log.md`) so later pages stay consistent.
- Work in the batches the step defines. After each batch, stop and say which batch is next.
- After each step or batch, update `dev/STATE.md`.

## Tokens

- From step 2 on, token values live in `dev/design/tokens.json`. Contrast ratios shown on the canvas come from `dev/scripts/validate-tokens.mjs`, never from mental arithmetic.
- To change a token: update `dev/design/tokens.json`, run `node dev/scripts/validate-tokens.mjs`, then update the canvas, then log it.

## One canvas

- There is a single design canvas; its link is in `dev/STATE.md`. `/design` is used only once, to create it. With a brand phase there is also the brand canvas, from the brand phase: it's a separate canvas, never the place for design system pages.
- All later work edits that same canvas: add pages and artboards to it, never create a second canvas.
- Use the page names listed in dev/docs/design-spec.md ("Artboard conventions").
- Change only what I ask for. If I edited artboards by hand, re-read them before editing and never overwrite my changes.

## impeccable

- **Allowed:** during the design phase use only `critique`; use `audit` only if I ask.
- **Invocation:** `/impeccable critique <target>`. As a plugin it may appear as `/impeccable:impeccable critique`.
- **Never run `document` or `extract`.** They read existing code and generate a `DESIGN.md`: a second source of truth next to the canvas and `dev/docs/design-spec.md`.
- **Never run any build or refine command** (`shape`, `bolder`, `quieter`, `colorize`, `typeset`, `distill`, `harden`, `polish`, `adapt`, …). They pick their own visual direction, edit files instead of the canvas, and may write their own `DESIGN.md`.
- **Skip `init` / `teach`.** Do not create PRODUCT.md. Product and audience context lives in dev/BRIEF.md: when `critique` simulates users, use the target audience described there.
- **Target:** point `critique` at the artboard files in the canvas's `project/` folder in the working tree (`.dc.html` files; `canvas.json` says which page each one belongs to). Never use the claude.ai canvas link, which the local browser can't open. If it still can't read the files, skip the check and say so.
- **Cost:** `critique` is heavy. Run it only where `design-prompts.md` says (steps 1 and 11), never on every canvas.

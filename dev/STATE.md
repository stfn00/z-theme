# Project state

The only file read at every session start, so keep it short. Update it in place at the end of every step, batch or session. History and reasons go in the Decision log (`dev/docs/decision-log.md`), not here.

## Current state

- **Phase:** design (becomes "theme development" at the handoff)
- **Design version:** in progress (becomes "v1.0 — approved YYYY-MM-DD" at the handoff)
- **Canvas link:** — (the single design canvas, created in design step 0c)
- **Canvas files:** — (path of the canvas's `project/` folder in the working tree)
- **Chosen rebranding:** — (entry number, after design step 0c)
- **Chosen visual direction:** — (entry number, after design step 1)
- **Tokens:** `dev/design/tokens.json` (from design step 2), validated by `dev/scripts/validate-tokens.mjs`
- **Open decisions:** D-012 (30-day lowest price source, before the commerce switch), D-020 (list price in catalog mode and remote delivery: ask the accountant)

## Next

- Design step 0c (Rebranding): create the single canvas and fill the Rebranding page with 5 proposals (dev/docs/design-prompts.md). The logo may be redrawn, crocus optional (D-047); D-014 for fonts.

## Design steps

Mark a step ☑ when done. For steps worked in batches (3, 4, 6), write the progress, e.g. "batch 2 of 5".

| Step | Status |
|---|---|
| 0a · Shopify constraints and platform decisions | ☑ |
| 0b · Brief stress test and inventory pruning | ☑ |
| 0c · Rebranding | ☐ |
| 1 · Directions | ☐ |
| 2 · Foundations, Tokens, tokens.json | ☐ |
| 3 · Atoms | ☐ |
| 4 · Molecules | ☐ |
| 5 · Organisms – Structure | ☐ |
| 6 · Organisms – Commerce | ☐ |
| 7 · Organisms – Content | ☐ |
| 8 · Templates – Commerce | ☐ |
| 9 · Templates – Content & Account | ☐ |
| 10 · Guidelines | ☐ |
| 11 · Final review | ☐ |
| Handoff to theme development | ☐ |

## Theme phases

Mark a phase ☑ when merged into `main`. For phases worked in batches (2–4c), write the progress, e.g. "batch 2 of 4".

| Phase | Status |
|---|---|
| 0 · Setup | ☐ |
| 1 · Foundations | ☐ |
| 2 · Atoms | ☐ |
| 3 · Molecules | ☐ |
| 4a · Organisms – Structure | ☐ |
| 4b · Organisms – Commerce | ☐ |
| 4c · Organisms – Content | ☐ |
| 5 · Templates | ☐ |
| 6 · Motion | ☐ |
| 7 · Robustness and QA | ☐ |
| 8 · Checkout, accounts and launch | ☐ |

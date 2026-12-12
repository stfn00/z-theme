# Project state

The only file read at every session start, so keep it short. Update it in place at the end of every step, batch or session. History and reasons go in the Decision log (`dev/docs/decision-log.md`), not here.

## Current state

- **Phase:** brand (becomes design at the brand handoff, then "theme development" at the design handoff)
- **Branding:** from naming
- **Brand version:** — (with a brand phase: becomes "v1.0 — approved YYYY-MM-DD" at the brand handoff)
- **Brand canvas link:** — (created in brand step 4)
- **Brand canvas files:** — (path of the brand canvas's `project/` folder in the working tree)
- **Chosen identity direction:** — (entry number, after brand step 4)
- **Design version:** in progress (becomes "v1.0 — approved YYYY-MM-DD" at the handoff)
- **Canvas link:** — (the single design canvas, created in design step 1)
- **Canvas files:** — (path of the canvas's `project/` folder in the working tree)
- **Chosen visual direction:** — (entry number, after design step 1; with a brand phase, derived from the identity direction)
- **Tokens:** `dev/design/tokens.json` (from design step 2), validated by `dev/scripts/validate-tokens.mjs`
- **Open decisions:** D-031 (urgent: `zafferanodeltaburno.it` doesn't resolve; client to check registrar and hosting), D-018 (trademark lawyer), D-019 (native English check of top 3 names), D-020 (biscuit partner), D-021 (jar and vial dimensions, needed by brand step 4), D-032 (price checks, non-blocking). None blocks brand step 2.

## Next

- Brand step 2 · Naming (branch `brand-2-naming`): the company name only; the architecture (dev/brand/identity.md) needs no other new names.

## Brand steps

Only with a brand phase; otherwise delete this table. Mark a step ☑ when done; in "keep name" mode, mark step 2 "— (no new names)" when no new names are needed.

| Step | Status |
|---|---|
| 0 · Brief stress test | ☑ |
| 1 · Audit, strategy and architecture | ☑ |
| 2 · Naming | ☐ |
| 3 · Verbal identity | ☐ |
| 4 · Identity directions | ☐ |
| 5 · Logo | ☐ |
| 6 · Brand guidelines | ☐ |
| Handoff to design | ☐ |

## Design steps

Mark a step ☑ when done. For steps worked in batches (3, 4, 6), write the progress, e.g. "batch 2 of 5".

| Step | Status |
|---|---|
| 0a · Shopify constraints and platform decisions | ☐ |
| 0b · Brief stress test and inventory pruning | ☐ |
| 1 · Directions (with a brand phase: canvas from the brand identity) | ☐ |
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

Mark a phase ☑ in its branch's last commit, before the merge into `main`. For phases worked in batches (2–4c), write the progress, e.g. "batch 2 of 4".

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

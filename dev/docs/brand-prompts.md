# Brand prompt sequence

Run this phase only when "Branding" in dev/BRIEF.md is "keep name" or "from naming": a new company, a rebranding, or a company changing business. With "none", start from `dev/docs/design-prompts.md`.

Before you start:
1. dev/BRIEF.md is filled in, "Branding" section included, and committed on `main`.
2. `.claude/CLAUDE.md` says "Current phase: BRAND" and imports `@../dev/docs/brand-workflow.md` (see the comment under those lines).
3. Run the steps in order, one per session (see "Sessions" in `.claude/CLAUDE.md`). Each step has its own branch, e.g. `brand-2-naming` (see "Git" in `.claude/CLAUDE.md`).

**A project already in design** (design steps done, maybe a design canvas) can still add a brand phase, e.g. when the company changes business mid-project:
1. Create the branch of brand step 0 from `main` (see "Git" in `.claude/CLAUDE.md`). Everything below happens on it, instead of on `main` as in "Before you start".
2. Fill the "Branding" field and section in dev/BRIEF.md. Switch `.claude/CLAUDE.md` to the brand phase (see the comment under the phase lines). In dev/STATE.md, set "Phase" to brand, "Branding" to the mode, and "Next" to brand step 0. Fill the "Brand steps" table, and set design steps 0b and 1, and any later design step already done, back to ☐: they are redone after the brand.
3. Commit, and start a new session, so the brand workflow loads. Keep the Decision log as it is: a brand decision that changes an earlier one supersedes it with a new entry.
4. The design canvas, if it exists, stays: design step 1 edits it instead of creating a new one (see its brand variant in `dev/docs/design-prompts.md`).

How it flows: strategy and architecture → names → voice → look. Each step builds on the decisions of the one before, so don't change their order. The brand is the company's: the storefront is one of its touchpoints.

---

## Brand step 0 — Stress-test the brief (type it yourself)

```
/grill-me the brand brief and the "Branding" section in dev/BRIEF.md, against dev/docs/brand-spec.md, before we start the branding: the company, its planned portfolio, its touchpoints and what must stay
```

When the interview is done:

```
Update dev/BRIEF.md with what we agreed during the grilling session. List any open question that blocks strategy, architecture or naming, and add each to the Decision log.
```

## Brand step 1 — Audit, strategy and architecture

```
Follow dev/docs/brand-spec.md ("Strategy and architecture"). Audit the company, its current and planned portfolio, its current brand and product brands (if any), its touchpoints, and the competitors in dev/BRIEF.md, researching their own sites and public pages, with links. Then propose 2–3 positioning options that differ in their point of difference, each with purpose, positioning statement, values, personality (is / is not), promise and proof points, and recommend one. Propose 2 brand architecture options for the current and planned lines and activities, including what happens to existing brands, and recommend one. Wait for my OK. Then create dev/brand/identity.md with the "Strategy" and "Architecture" sections for the chosen options, including the audit summary and the brand story, and log the decisions.
```

## Brand step 2 — Naming (only when new names are needed)

Runs in "from naming" mode, or when the architecture from step 1 needs new names for lines or activities. Otherwise, skip it.

```
Follow dev/docs/brand-spec.md ("Naming"), the strategy and the architecture in dev/brand/identity.md. Say which names we need (company, lines, activities). For each, write into dev/brand/naming.md: the naming brief, 3–4 territories, at least 60 candidates across at least 6 name types with a one-line rationale each, the kill screen, and a scored shortlist of 8–10. Run every check on the shortlist and record method, result and link for each; mark anything you couldn't complete as "not verified". Add the pre-mortem on the top 5 and recommend the top 3, ranked, safer and bolder. Wait for my choice.
```

After you choose:

```
The name is [name] (for [company / line]). Add it to the "Names" section of dev/brand/identity.md (meaning, pronunciation, rationale, check results with their date, what's still to confirm), set "Brand name", "Canvas title" and "Brand canvas title" in dev/BRIEF.md if it's the company name, and log the decision with the runners-up.
```

Before going further, have native speakers check the top names in the markets' languages, a trademark lawyer confirm the name, and register the domains and social handles yourself. The checks in `dev/brand/naming.md` are preliminary.

## Brand step 3 — Verbal identity

```
Follow dev/docs/brand-spec.md ("Verbal identity") and dev/brand/identity.md. Propose the tone of voice principles with do and don't examples, how the voice flexes by context and audience (consumers, trade, visitors), the story in three lengths, 5 tagline options for the company with translations and your recommendation, messaging pillars, product naming and descriptors following the architecture, and the glossary. Copy in the storefront and market languages from dev/BRIEF.md. Wait for my OK, then add the "Verbal identity" section to dev/brand/identity.md and log the tagline and voice decisions.
```

## Brand step 4 — Create the brand canvas: identity directions

```
/design Follow dev/BRIEF.md, dev/docs/brand-spec.md and dev/brand/identity.md. Create the single brand canvas, titled as in dev/BRIEF.md ("Brand canvas title"). Set up the pages listed in "Brand canvas pages" in dev/docs/brand-spec.md. Fill the "Brand platform" and "Brand architecture" pages from dev/brand/identity.md, and the "Identity directions" page with 3 clearly distinct identity directions, as described in "Visual identity" in dev/docs/brand-spec.md, with logo concepts made with the logo-design skill's process, the architecture made visible, and the applications. Finish with a comparison artboard and your recommendation. Annotations in English; copy in the default storefront language. When published, write the canvas link and the path of its project/ folder into "Brand canvas link" and "Brand canvas files" in dev/STATE.md. Don't close the step yet: it ends when I pick a direction.
```

After step 4:
- pick a direction (you can tweak it on the canvas);
- tell Claude Code: `Add a Decision log entry for identity direction [X] and its key traits, and point "Chosen identity direction" in dev/STATE.md to it. On the Identity directions page, mark direction [X] as chosen and the others as archived. Then close brand step 4.`

## Brand step 5 — Logo

```
Follow dev/docs/brand-spec.md ("Logo"), the "Logo" section of dev/docs/brand-workflow.md and the chosen identity direction. Plan the logo system for this company (versions, line lockups from the architecture, one-color versions for the print techniques in dev/BRIEF.md) and wait for my OK. Then finish the logo with the logo-design skill: outline the type, adjust it optically, write the SVG masters to dev/brand/logo/, run svg_audit.py on each, test them on the skill's preview sheet at screen and label sizes on every background the brief needs, fix what doesn't hold, and export the variants and the web icons to dev/brand/logo/exports/ with export_variants.py. Fill the "Logo" page of the brand canvas with the logo system, line lockups, construction, clear space, minimum sizes, color versions, print techniques and misuse examples. Add the logo part of the "Visual identity" section to dev/brand/identity.md, listing every file in dev/brand/logo/ and what it's for, and log the decisions. Edit the existing canvas; do not create a new one.
```

## Brand step 6 — Brand guidelines

```
Follow dev/docs/brand-spec.md and the chosen identity direction. Complete the "Visual identity" section of dev/brand/identity.md: final palette in hex with roles, proportions and line colors (and approximate print references if printed applications are in scope), contrast ratios computed by a script, typefaces with source, license, web, print and logo rights and whether they are in Shopify's font library, imagery art direction and graphic devices; then the "Applications" section, with the label and packaging system across lines and every touchpoint in scope in dev/BRIEF.md. Flag any typeface that needs a paid license. Wait for my OK on palette and typefaces. Then fill the "Color", "Typography", "Imagery & graphic devices", "Voice" and "Applications" pages of the brand canvas from dev/brand/identity.md and dev/brand/logo/. Edit the existing canvas; do not create a new one.
```

Then check the whole phase:

```
Review the brand canvas, dev/brand/identity.md and dev/brand/logo/ against dev/docs/brand-spec.md ("Quality criteria") and dev/BRIEF.md. List values on the canvas that differ from the files, missing pages or checks, planned lines that don't fit the architecture or the label system, names, taglines or copy not checked in every storefront and market language, "not verified" checks still open, and unlicensed typefaces. Propose fixes and apply them after my OK.
```

---

## Handoff to design

When the brand identity is approved, and any paid typeface license is bought:

```
Freeze the brand as v1.0. Check that the brand canvas matches dev/brand/identity.md and dev/brand/logo/; if anything disagrees, list the conflicts and wait. Then update dev/BRIEF.md so the design phase starts from the new brand: "Brand name" and the canvas titles, "Who they are" and "Brand personality" from the strategy, and "Existing assets" pointing to dev/brand/identity.md, dev/brand/logo/ and the brand canvas. In dev/STATE.md: set "Phase" to design, "Brand version" to "v1.0 — approved [today's date]", mark the handoff done, and set "Next" to the first design step still to do: 0a in a new project, 0b in a project that was already in design (the brief has changed). Add a Decision log entry for the freeze. Finally, in .claude/CLAUDE.md, switch the current phase to DESIGN and the import to @../dev/docs/design-workflow.md. Don't touch the canvas.
```

The brand is complete on its own at this point: labels, signage and the other applications can go to a printer or a designer from `dev/brand/` and the brand canvas. For the storefront, start a new session, so the design workflow loads, and continue with `dev/docs/design-prompts.md`. Design step 1 uses its brand variant: it creates the design canvas from the brand identity instead of exploring directions.

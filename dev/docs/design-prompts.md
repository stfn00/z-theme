# Design prompt sequence (one canvas, many pages)

Before you start:
1. The kit's `template/` contents are in the project root, dev/BRIEF.md is filled in, and everything is committed on `main` and pushed to the remote. With a brand phase, the brand phase (`dev/docs/brand-prompts.md`) is done and handed off first. Claude Code loads `.claude/CLAUDE.md` automatically; it imports the design workflow and points to everything else.
2. Run the steps in order. Spread them over several days: artboards use many tokens, and the state is saved in `dev/STATE.md`. Run one step or batch per session (see "Sessions" in `.claude/CLAUDE.md`).
3. Each step has its own branch: Claude creates it from `main`, commits after each batch, pushes it when the step is done and, after your OK, merges it into `main` and pushes `main` (see "Git" in `.claude/CLAUDE.md`).

How the canvas grows:
- Only step 1 uses `/design`: it creates the single canvas. Every later step is a regular prompt that adds a page to that same canvas.
- If you edit artboards by hand on the canvas, save before sending the next prompt. Claude must not overwrite your edits.

**Batches.** Steps 3, 4 and 6 cover dozens of components. They start with a plan that splits the page into batches of about 6 components; each batch is one prompt:

```
Continue with the next batch on the "<page>" page, following the plan.
```

**impeccable:** only `critique`, only in steps 1 and 11 (rules in `dev/docs/design-workflow.md`).

---

## Step 0a — Verify Shopify constraints and platform decisions (regular prompt)

```
Read dev/BRIEF.md, dev/docs/design-spec.md and dev/docs/platform.md. Using the Shopify AI Toolkit (not general web search), verify today's customization limits for the plan in dev/BRIEF.md on: checkout and customer accounts, accelerated checkout buttons, Search & Discovery filters, the font library, theme editor color schemes, the native cookie banner, Markets (currencies, languages, shipping restrictions), and every app in dev/BRIEF.md. Update the "Shopify constraints" section of dev/docs/platform.md with what you find, including source links.
Then review dev/docs/platform.md, which holds proposed defaults: re-verify each decision, the browser support table, the Support column of the native features table and every check the file assigns to step 0a against today's docs, and propose for each whether to keep, change or drop it for this project. List the components in the dev/docs/design-spec.md inventory that Shopify or a planned app would render instead of the theme. Flag anything in dev/BRIEF.md that conflicts with these limits. Draft dev/docs/data-model.md from the product information in dev/BRIEF.md, following P10 (metafield and metaobject definitions: namespace.key, type, validation, template that shows it). Wait for my OK, then update dev/docs/platform.md (with today's approval date) and add the decisions to the Decision log.
```

## Step 0b — Stress-test the brief and prune the inventory (type it yourself)

```
/grill-me the brief in dev/BRIEF.md and the design scope in dev/docs/design-spec.md, before we start visual design
```

When the interview is done:

```
Update dev/BRIEF.md with what we agreed during the grilling session. Then prune the component inventory in dev/docs/design-spec.md against dev/BRIEF.md and dev/docs/platform.md: for each component, keep it, drop it (out of scope for v1) or mark it as provided by Shopify or an app (mapping artboard only). Show me the list and wait for my OK, then apply it and add one Decision log entry per change.
```

## Step 1 — Create the canvas: Directions page

```
/design Follow dev/BRIEF.md and dev/docs/design-spec.md. Create the single design canvas, titled as in dev/BRIEF.md ("Canvas title"). Set up the canvas pages listed in "Artboard conventions" in dev/docs/design-spec.md, and fill only the "Directions" page for now: 5 clearly distinct visual directions, not variations on one idea: each differs from the others in at least palette, typography and shape language. One row of artboards per direction, with a title note: concept and rationale against the brief, moodboard described in words, indicative palette with contrast ratios, type pairing with scale, shape language (radius, borders, density), photography treatment, motion tone, then a preview of the homepage hero, a product card and the PDP above the fold, on mobile and desktop. Finish with a comparison artboard covering strengths, risks and your recommendation. Annotations in English; website copy in the default storefront language. When published, write the canvas link and the path of its project/ folder into "Current state" in dev/STATE.md. Don't close the step yet: it ends when I pick a direction.
```

After step 1:
- pick a direction (you can tweak it on the canvas);
- tell Claude Code: `Add a Decision log entry for direction [X] and its key traits, and point "Chosen visual direction" in dev/STATE.md to it. On the Directions page, mark direction [X] as chosen and the others as archived.`

Critique of the chosen direction (optional, recommended):

```
/impeccable critique the artboard files of direction [X] on the Directions page of the canvas (path in dev/STATE.md; canvas.json shows which files belong to that page). Judge them against dev/BRIEF.md and the anti-template rules in dev/docs/design-spec.md, and use the target audience in dev/BRIEF.md as the users to simulate. Review only: do not edit any file.
```

If the critique raises points you agree with, apply them by editing the canvas, then log them.

Then: `Close step 1.`

**With a brand phase**, use this prompt instead of the one above: the brand phase already chose the identity, so step 1 creates the canvas and turns the identity into one UI direction, without exploring alternatives.

```
/design Follow dev/BRIEF.md, dev/docs/design-spec.md and the brand identity: dev/brand/identity.md, the logo files in dev/brand/logo/ and the brand canvas (its project/ folder: "Brand canvas files" in dev/STATE.md). Create the single design canvas, titled as in dev/BRIEF.md ("Canvas title"); it's separate from the brand canvas. Set up the canvas pages listed in "Artboard conventions" in dev/docs/design-spec.md, and fill only the "Directions" page, with one direction: the brand identity applied to the UI. Use the brand's palette, typefaces, logo and imagery as they are, and propose what the brand doesn't define: shape language (radius, borders, density), UI type scale, motion tone and how the brand's boldness shows in the interface. A title note gives the rationale against the brand identity, then a preview of the homepage hero, a product card and the PDP above the fold, on mobile and desktop. Annotations in English; website copy in the default storefront language. When published, write the canvas link and the path of its project/ folder into "Current state" in dev/STATE.md. Wait for my OK on the UI choices, then add a Decision log entry for the direction and point "Chosen visual direction" in dev/STATE.md to it.
```

If the design canvas already exists (a brand phase added to a project already in design), don't use `/design`: send the same prompt without `/design`, and replace "Create the single design canvas … separate from the brand canvas. Set up the canvas pages …" with "Edit the existing design canvas (link in dev/STATE.md): on the Directions page, mark the earlier directions as archived and add one direction". Pages filled before the brand phase are reviewed when their steps are redone.

The critique above is optional here too, on the new direction. Then: `Close step 1.`

## Step 2 — Foundations, Tokens and tokens.json

```
Follow dev/docs/design-spec.md and the chosen direction. On the canvas (link in dev/STATE.md), fill the "Foundations" page with: Design Principles (with verifiable rules), Colors (primitives, tonal scales, semantic colors), Section Color Schemes, Typography (full hierarchy plus commerce typography for prices), Spacing, Layout & Grid with breakpoints, Borders & Elevation, Iconography, Imagery & Art Direction, Motion & Interaction (exact values for every motion spec, choreography rules and a "do not animate" list).
Before drawing the Tokens page, write dev/design/tokens.json in W3C Design Tokens (DTCG) format: $value, $type, $description, and references like {color.sand.100}. Three tiers: primitives hold raw values; semantic and component tokens only reference other tokens. Responsive pairs keep one name: mobile in $value, desktop and fluid clamp() in $extensions.theme. Include every section color scheme with all its roles.
Then write dev/scripts/validate-tokens.mjs (Node, no dependencies) that fails if a reference doesn't resolve, if a raw value appears outside primitives, or if a planned color pair or any scheme role pair falls below its WCAG 2.2 AA threshold; it prints every ratio. Run it and fix until it passes.
Fill the "Tokens" page from dev/design/tokens.json, as name/value/reference/usage tables, plus a naming-convention artboard with examples and counter-examples. Contrast ratios on the canvas are the ones the script printed. Edit the existing canvas; do not create a new one. Log the token naming rules and the chosen color schemes in the Decision log.
```

## Step 3 — Atoms page

```
Follow dev/docs/design-spec.md using only the tokens in dev/design/tokens.json. Plan the "Atoms" page: list the atoms left in the inventory, mark which use the short spec, and split them into batches of about 6 in inventory order. Wait for my OK. Then fill the first batch: one artboard per atom, each covering every point in "What a component artboard must show" (or the short spec). Edit the existing canvas; do not create a new one. Stop after the batch and tell me which one is next.
```

## Step 4 — Molecules page

```
Follow dev/docs/design-spec.md using only the tokens and atoms already defined. Plan the "Molecules" page in batches of about 6, as in step 3, and wait for my OK. Then fill the first batch: one artboard per molecule with the full component spec, including its "Composed of" list of atoms. Edit the existing canvas; do not create a new one. Stop after the batch and tell me which one is next.
```

## Step 5 — Organisms – Structure page

```
Follow dev/docs/design-spec.md, reusing the atoms and molecules already defined. On the canvas, fill the "Organisms – Structure" page with artboards for the structure organisms left in the inventory: Announcement Bar, Header, Desktop Navigation, Mega Menu, Mobile Navigation (with the Localization Selector molecule), Search Overlay, Predictive Search (states: typing, results, no results), Footer, Modal, Drawer, Cookie Consent Banner. Components marked as provided by Shopify or an app (e.g. the native cookie banner) get a mapping artboard only. Each other artboard carries the full component spec; for sticky elements and overlays, also show focus management and z-index layering. Edit the existing canvas; do not create a new one.
```

## Step 6 — Organisms – Commerce page

```
Follow dev/docs/design-spec.md, reusing the atoms and molecules already defined. Plan the "Organisms – Commerce" page in batches of about 6 and wait for my OK. It covers the commerce organisms left in the inventory: Product Card, Product Grid, Product Gallery, Product Information (with the product information required in dev/BRIEF.md), Product Purchase Form (including Shopify accelerated checkout buttons and, if planned, the subscription app slot), mobile Sticky Add to Cart, Quick Add, Size / Format Guide, Product Recommendations, Product Comparison, Recently Viewed, Complementary Products, Collection Card, Collection Navigation, Collection Filters, Filter Drawer, Cart Item, Cart Drawer, Cart Summary.
Wherever they apply, always show: sold out, on sale (with the 30-day lowest price if EU price rules apply), unit price, many variants, unavailable combination, variant not shippable to the current market, every special case in dev/BRIEF.md, empty cart, add to cart success and error. Then fill the first batch. Edit the existing canvas; do not create a new one. Stop after the batch and tell me which one is next.
```

## Step 7 — Organisms – Content page

```
Follow dev/docs/design-spec.md, reusing the components already defined. On the canvas, fill the "Organisms – Content" page with artboards for the content organisms left in the inventory: Promotional Banner, Hero Section, Editorial Section, Image with Text, Multicolumn Section, Reviews Section (including 0 reviews and the reviews app widget, if planned), Newsletter Section, FAQ Section, Trust and Benefits Section. For each section, show its variants across the color schemes and the settings the merchant can change in the theme editor. Edit the existing canvas; do not create a new one.
```

## Step 8 — Templates – Commerce page

```
Follow dev/docs/design-spec.md. On the canvas, fill the "Templates – Commerce" page with template artboards (structure, hierarchy and assembly rules only, using existing components, on mobile and desktop): Homepage, Collection List, PLP, PDP, Search Results, Cart, 404, Password Page, Gift Card, plus any alternate product template the brief needs (e.g. a subscription product). For each, mark fixed vs. reorderable sections, reading order and empty states. Edit the existing canvas; do not create a new one.
```

## Step 9 — Templates – Content & Account page

```
Follow dev/docs/design-spec.md. On the canvas, fill the "Templates – Content & Account" page with template artboards (structure only, on mobile and desktop): Customer Account, Login and Registration, Contact, About, Editorial Page, Blog Listing, Blog Article, Legal and Policy, plus any extra page the brief needs (e.g. a B2B page for a secondary audience). For account and login, highlight what Shopify manages and how to keep it consistent with the tokens. Log every extra template in the Decision log. Edit the existing canvas; do not create a new one.
```

## Step 10 — Guidelines page

```
Follow dev/docs/design-spec.md. On the canvas, fill the "Guidelines" page with cross-cutting documentation artboards: an Atomic Design hierarchy map (which component uses which), Accessibility Guidelines, Responsive Guidelines, Composition Guidelines, Content Guidelines, UX Writing Guidelines (tone of voice and microcopy in the default storefront language for CTAs, errors, empty states, availability, shipping and cookies, with right and wrong examples), a Do's and Don'ts summary, and consistency with Shopify checkout. Guidelines in English; microcopy examples in the storefront language. Edit the existing canvas; do not create a new one.
```

## Step 11 — Final review

```
/impeccable critique the artboard files on the "Templates – Commerce" and "Templates – Content & Account" pages of the canvas (path in dev/STATE.md; canvas.json shows which files belong to each page), focusing on Homepage, PLP, PDP and Cart. Check hierarchy, clarity, consistency and generic-template patterns, and use the target audience in dev/BRIEF.md as the users to simulate. Review only: do not edit any file.
```

```
Review every page of the canvas against dev/docs/design-spec.md and dev/design/tokens.json, taking the impeccable critique into account. Run node dev/scripts/validate-tokens.mjs. List token and naming inconsistencies, values on the canvas that differ from dev/design/tokens.json, contrast ratios below threshold, missing states or edge cases, unused or duplicated components, and any system text not in English or website copy not in the storefront language. Propose fixes, and once I confirm, apply them by editing the existing canvas (and dev/design/tokens.json first, for token changes).
```

---

## Handoff to theme development

When the design system is approved:

```
Freeze the design as v1.0. Run node dev/scripts/validate-tokens.mjs and check that dev/design/tokens.json matches the Tokens page of the canvas; if anything disagrees, list the conflicts and wait. Then, in dev/STATE.md: set "Phase" to theme development, "Design version" to "v1.0 — approved [today's date]" with the canvas's current version, mark each open decision as blocking or non-blocking for theme development, mark the handoff done and set "Next" to theme "Before you start". Add a Decision log entry for the freeze. Finally, in .claude/CLAUDE.md, switch the current phase to THEME DEVELOPMENT and the import to @../dev/docs/theme-workflow.md. Don't touch the canvas.
```

Then start a new session, so the theme workflow loads, and continue with `dev/docs/theme-prompts.md`.

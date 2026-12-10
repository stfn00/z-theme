# Theme prompt sequence

Start here after the "Handoff to theme development" in `dev/docs/design-prompts.md`: the design is frozen as v1.0 and `.claude/CLAUDE.md` imports `dev/docs/theme-workflow.md`. Run the phases in order.

Every implementation phase works the same way:
1. **Plan:** Claude lists files, settings and open questions, then waits for your OK.
2. **Implement.**
3. **Verify:** theme check, Shopify AI Toolkit validation, browser check against the artboards.
4. **Commit:** each validated component or batch is committed on the phase branch, following the Git rules in `dev/docs/theme-workflow.md`.
5. **Close the phase:**
   - update dev/STATE.md;
   - log any approved deviation in the Decision log;
   - Claude runs `/code-review` on the phase branch and fixes the findings you approve;
   - after your OK, Claude merges into `main`;
   - you push.

---

## Before you start

1. A Shopify development store and the latest Shopify CLI; Node.js 22+.
2. Stress-test this plan:
   ```
   /grill-me the theme development plan in dev/docs/theme-prompts.md, against dev/BRIEF.md, .claude/rules/product-requirements.md and dev/docs/theme-workflow.md
   ```
   Then: `Update dev/docs/theme-prompts.md and dev/docs/theme-workflow.md with what we agreed.`

**Store data, in parallel (you, in the Shopify admin).** The theme can only be tested with realistic data, taken from dev/BRIEF.md:
- **Catalog:**
  - every collection, with a few real products in each;
  - one product with every value of each variant type;
  - one product for each special case in dev/BRIEF.md (pre-order, limited batch, …);
  - one sold-out product, and one discounted product with its compare-at price;
  - if subscriptions are planned, the subscription product.
- **Metafields and metaobjects:** create the definitions in `dev/docs/data-model.md` and fill them for the test products.
- **Markets and shipping:**
  - the markets, languages and currencies in dev/BRIEF.md;
  - delivery profiles for the shipping restrictions in dev/BRIEF.md, with the excluded countries;
  - country and language redirection as decided in `dev/docs/platform.md` (P2).
- **Apps:** the planned apps in dev/BRIEF.md, plus those approved in `dev/docs/platform.md`.
- **Customer privacy:** if `dev/docs/platform.md` uses the native cookie banner, activate it for the regions that need it (Settings › Customer privacy). Its colors and texts are set in Phase 8.
- **Newsletter:** turn on double opt-in for marketing emails.

---

## Phase 0 — Setup

```
Follow CLAUDE.md. Set up the project. The repository root becomes the theme; everything else stays in dev/ (see "Repository layout" in dev/docs/theme-workflow.md).
1. Git:
   - check the repository state (git status, current branch);
   - check that .gitignore (shipped with the kit) covers dev/node_modules/, .impeccable/, .env, .claude/settings.local.json and OS files;
   - make .githooks/pre-commit executable, and tell me the exact command to point git at .githooks/. I run it myself, because you may not change git config. Wait until I confirm it's done;
   - if the repository has no commits yet, make an initial commit on main with the existing files (.claude/ with CLAUDE.md, settings.json, rules/, hooks/ and skills/; .githooks/; dev/; .gitignore; .shopifyignore);
   - then create and work on branch phase-0-setup.
2. Create the theme following https://shopify.dev/docs/storefronts/themes/getting-started/create (check it in the Shopify AI Toolkit docs). shopify theme init clones Skeleton into a new folder, so run it in a temporary folder outside the repository, then:
   - move Skeleton's theme folders (assets/, blocks/, config/, layout/, locales/, sections/, snippets/, templates/) to the repository root;
   - never copy its .git folder;
   - list every other file it ships (README, LICENSE, .github/, .gitignore, .shopifyignore, .theme-check.yml, …) and propose for each: merge into ours, keep at the root because the CLI or theme check needs it there, or leave out. Read its README before deleting the temporary folder. Wait for my OK.
   If the design canvas folder sits at the root, leave it there and add it to .shopifyignore.
   Don't run theme dev yet: I do the first run myself (shopify theme dev --path . --store <my-store>), because it needs my login; I'll also check that nothing from dev/ or .claude/ is uploaded. Steps 4–5 of that guide (theme push, theme publish) are mine too.
3. Read dev/docs/platform.md. Then read Skeleton's README and structure, and its conventions for CSS, JavaScript, theme blocks, snippets and locales.
4. Propose how our rules fit Skeleton:
   - folder usage;
   - where the generated token CSS lives and how it loads;
   - section/block/snippet naming;
   - how color schemes are applied;
   - a hidden page.styleguide template that renders every component for QA.
   Wait for my OK.
5. After my OK, write the agreed conventions into the path-scoped rules .claude/rules/theme-liquid.md and .claude/rules/theme-css-js.md (add another rule file with its own paths if a convention covers other files), run shopify theme check --path . (if it reports files from dev/ or .claude/, exclude them in the theme check config), and commit following the Git rules.
```

## Phase 1 — Foundations

```
Follow CLAUDE.md. Implement the foundations from dev/design/tokens.json and the Foundations and Tokens pages of the canvas:
1. Token CSS with Style Dictionary v5 (dev/docs/platform.md, P5):
   - dev/package.json with Style Dictionary as a dev dependency (Node.js 22+), config in dev/scripts/; run npm with --prefix dev;
   - custom transforms for mobile/desktop pairs and fluid clamp() values stored in $extensions.theme;
   - output into the theme location agreed in Phase 0;
   - an executable dev/scripts/check-tokens that builds to a temporary folder and fails if the result differs from the committed CSS (the pre-commit hook runs it);
   - an executable dev/scripts/check-raw-values (no dependencies) that scans the CSS, JavaScript and Liquid files in the theme folders and fails on hex colors, px and ms values outside the generated token CSS. Allowed exceptions, each explained in a comment in the script: media and container query breakpoints (custom properties can't be used there), settings defaults in config/ and {% schema %}, and any other case agreed in Phase 0. The pre-commit hook runs it.
   Check the current Style Dictionary docs through Context7 before writing the config.
2. settings_schema.json:
   - color_scheme_group with every scheme in dev/design/tokens.json and every role Shopify's editor preview needs;
   - font_picker defaults: the font families in dev/design/tokens.json. First check their handles and weights in the Shopify font library through the Shopify AI Toolkit; if one is missing, stop and propose the fallback named in the Decision log (or ask me if there is none);
   - per-market settings named in dev/BRIEF.md or the Decision log (e.g. a free-shipping threshold).
3. layout/theme.liquid:
   - font loading;
   - the token CSS;
   - the import map and the CSS layer order (dev/docs/platform.md, P9);
   - color scheme classes;
   - the focus ring;
   - prefers-reduced-motion base rules;
   - skip link;
   - lang attribute.
4. Locale files for every storefront language in dev/BRIEF.md, with the structure for all strings. The default language must be the .default.json file: if Skeleton's default locale is a different language, rename the files accordingly.
5. The page.styleguide template, rendering color schemes, type scale, spacing and icons.
Plan first and wait for my OK. Verify contrast in the browser for each scheme, then update dev/STATE.md.
```

## Phase 2 — Atoms

```
Follow CLAUDE.md. Implement every atom from the Atoms page of the canvas (artboard files: path in dev/STATE.md). For each atom, follow its artboard exactly: anatomy, variants, states, tokens, accessibility notes and Shopify mapping. Add each atom to page.styleguide in all its states. Plan first (atom → file type → file name) and wait for my OK. Then work in batches of about 6 atoms, verifying each batch at 390 and 1440 px against the artboards before the next.
```

## Phase 3 — Molecules

```
Follow CLAUDE.md. Implement every molecule from the Molecules page of the canvas, composing only the atoms already built, as listed in each artboard's "Composed of" list. Same method as Phase 2: plan, my OK, batches of about 6, styleguide entries, browser check against the artboards.
```

## Phase 4a — Organisms – Structure

```
Follow CLAUDE.md. Implement the organisms on the "Organisms – Structure" page of the canvas, as sections and theme blocks according to each artboard's Shopify mapping:
- Header with the <shopify-account> component and cart count;
- navigation, mega menu, mobile navigation with the Localization Selector;
- footer;
- modal and drawer;
- search overlay with predictive search;
- components with a mapping artboard only (e.g. the native cookie banner) are not built: only check that they never hide focus or the sticky add to cart.
Check focus management and z-index tokens on every overlay and sticky element. Plan first (organism → section, block or snippet → file name, split into batches) and wait for my OK. Then work in batches of about 6 organisms, verifying each batch at 390 and 1440 px against the artboards before the next; update dev/STATE.md after each batch.
```

## Phase 4b — Organisms – Commerce

```
Follow CLAUDE.md. Implement the organisms on the "Organisms – Commerce" page of the canvas: product card and grid, gallery, product information (from the metafields and metaobjects in dev/docs/data-model.md), purchase form (accelerated checkout buttons styled only through their CSS properties; @app slot for the subscription plan selector, if planned), sticky add to cart, quick add, size / format guide, recommendations, collection navigation, filters and filter drawer, cart item, cart drawer and cart summary, and any other commerce organism on that page. Cover every case shown on the artboards with the real store data, including: sold out (with back-in-stock signup, if an app provides it), on sale (with the 30-day lowest price, if EU price rules apply), unit price, every variant type, variant not shippable to the current market, subscription in cart (if planned), empty cart, add to cart success and error. Plan first (organism → section, block or snippet → file name, split into batches) and wait for my OK. Then work in batches of about 6 organisms, verifying each batch at 390 and 1440 px against the artboards before the next; update dev/STATE.md after each batch.
```

## Phase 4c — Organisms – Content

```
Follow CLAUDE.md. Implement the sections on the "Organisms – Content" page of the canvas: hero, promotional banner, editorial, image with text, multicolumn, reviews (@app slot and 0 reviews state, if a reviews app is planned), newsletter (as in dev/docs/platform.md, P3), FAQ, trust and benefits. Expose exactly the theme editor settings shown on each artboard, and respect the color scheme usage limits in the Decision log. Plan first (section → file name, split into batches) and wait for my OK. Then work in batches of about 6 sections, verifying each batch at 390 and 1440 px against the artboards before the next; update dev/STATE.md after each batch.
```

## Phase 5 — Templates

```
Follow CLAUDE.md. Build the JSON templates from the two Templates pages of the canvas: every template there, including alternate product templates and the extra pages logged in the Decision log. Use the section order, color scheme and fixed/reorderable rules shown on each artboard. Add the structured data snippet to the templates that need it (dev/docs/platform.md, P8) and check it with Google's Rich Results Test on the preview. Fill all storefront strings in every language in dev/BRIEF.md; the longest language is the length test. Plan first and wait for my OK.
```

## Phase 6 — Motion

```
Follow CLAUDE.md. Run find-animation-opportunities on the theme and compare its proposals with the motion tokens and the "do not animate" list on the Foundations page of the canvas. Show me the list, then implement the approved ones with animate and choreograph, using only motion tokens and covering reduced motion. Finish with animation-performance.
```

Then, yourself: `/review-animations`.

## Phase 7 — Robustness and QA

```
Follow CLAUDE.md. Harden and check the theme:
1. break-ui with worst-case data: long names in the longest language in dev/BRIEF.md, 0 reviews, missing images, empty states.
2. fix-layout-shift on images, fonts and app widgets.
3. mobile-native for viewport, safe areas and touch.
4. chrome-devtools-mcp on homepage, PLP, PDP and cart, at 390 and 1440 px:
   - Lighthouse audit;
   - performance trace;
   - layout shift;
   - console errors;
   - accessibility tree;
   - axe-core, injected into the page through chrome-devtools-mcp (no dependency in the repository), on every color scheme in use;
   - keyboard-only pass.
Report every issue with its fix, then apply the fixes after my OK.
```

## Phase 8 — Checkout, accounts and launch

```
Follow CLAUDE.md and the "Checkout and customer accounts" constraints in dev/docs/platform.md. Write dev/docs/launch-checkout-branding.md: a step-by-step list of exactly what to set in the checkout editor for the plan in dev/BRIEF.md (logo, palette, colors, fonts), with values from dev/design/tokens.json, and what can't carry over. Add a section to the same file for each component that Shopify or an app renders (per dev/docs/platform.md, e.g. the native cookie banner or a geolocation app): which settings to set, colors mapped from the tokens, and texts in every storefront language. For a cookie banner, "Reject" stays as prominent as "Accept". Then write dev/docs/launch-checklist.md covering: theme check, all markets and languages, shipping restrictions per market, filters, every planned app end to end (including subscription purchase, if planned), cookie consent, tracking pixels firing only after consent (P7), structured data on the live preview (P8), legal pages, 404 and password page, and the store-admin checks still open in the Decision log.
```

Then apply checkout branding and the app and banner settings in the admin yourself, following `dev/docs/launch-checkout-branding.md`.

---

## Final review

```
Review the whole theme against .claude/rules/product-requirements.md, dev/design/tokens.json and the canvas. List: raw values outside the token CSS, components that differ from their artboard, missing states, hard-coded strings, theme check warnings, accessibility gaps, and anything out of v1 scope. Propose fixes and apply them after my OK.
```

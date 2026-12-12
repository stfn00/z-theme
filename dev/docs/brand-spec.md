# Brand spec

What the brand phase must produce, in files and on the brand canvas. Used only in the brand phase, which runs only when "Branding" in dev/BRIEF.md isn't "none". Once the brand is frozen, `dev/brand/` and the brand canvas are the brand identity, and the design phase builds on them.

**The brand belongs to the company, not to the store.** The company may be new, rebranding, or changing business: a farm that is just starting, or a saffron producer that becomes a farm making oil and more. The storefront is one touchpoint among many (labels, packaging, signage, markets and fairs, trade customers, social), and the identity must serve all of them, for today's products and the ones planned.

**Scope:** company strategy and brand architecture, naming (company and product lines, when needed), verbal identity, visual identity, the final logo files and the brand guidelines.
- No UI design: components, templates and tokens belong to the design phase.
- No storefront code.
- No legal or regulatory sign-off: trademarks, protected designations and label rules are flagged for a professional, never declared compliant.

**Language rules**
- Strategy, specs, rationale and annotations in English.
- Names, taglines and copy examples in the default storefront language, with the other storefront languages and the languages of the markets in dev/BRIEF.md where the step asks for them.

---

## Outputs

| Output | Content | Step |
|---|---|---|
| `dev/brand/identity.md` | The written brand identity: Strategy, Architecture, Names, Verbal identity, Visual identity, Applications. The source of truth the design phase reads. | 1–6 |
| `dev/brand/naming.md` | Naming brief, territories, candidates, shortlist with checks, recommendation. Only when the brand needs new names. | 2 |
| `dev/brand/logo/` | Final SVG master files, and their exports in `dev/brand/logo/exports/` (see "Logo files"). | 5 |
| Brand canvas | The visual brand guidelines, on the pages listed in "Brand canvas pages". | 4, 5, 6 |

---

## Strategy and architecture (step 1)

**Audit**
- The company: where it comes from and where it's going. Founders, history, the land and the place, how products are made, certifications (organic, protected designations, …), what's changing and why.
- Portfolio: current product lines and activities, and those planned in "Branding" in dev/BRIEF.md (products, agritourism, tastings, trade supply, …).
- Current brand, if there is one, including product brands that already exist (e.g. the saffron's): what it says, how it looks, what has equity and must stay, what doesn't work and why.
- Channels and touchpoints: where customers, trade buyers and visitors meet the brand, from dev/BRIEF.md.
- Category and competitors: for each competitor in dev/BRIEF.md (and any others the research finds), its positioning, price level, name style, visual codes and voice; for a company spanning several categories, the codes of each. Then the clichés to avoid and the space nobody owns.
- Sources: the competitors' own sites and public pages, linked. No invented facts: when something can't be verified, say so.

**Brand platform**
- Purpose: why the company exists beyond selling.
- Positioning statement: for [audience], [brand] is the [frame of reference] that [point of difference], because [reasons to believe]. The frame of reference covers the whole planned portfolio, not one product.
- Audiences: consumers, trade buyers (shops, restaurants, distributors) and visitors where they apply, with the insight that moves each.
- Values: 3–4, each with what it means in practice.
- Personality: 3–5 traits, each as "is / is not" (e.g. "warm, not sugary").
- Promise and proof points: what customers can count on, and the facts that prove it.
- Brand story: 150 words or fewer.

**Brand architecture.** How the company brand relates to its product lines and activities, now and as the portfolio grows:
- the options: one company brand for everything (branded house), lines endorsed by the company brand, separate product brands (house of brands), or a mix;
- what happens to existing brands (e.g. the saffron brand becomes a line, the company brand, or retires);
- how lines are named (descriptive like "Olio extravergine", or with their own names) and how they are told apart;
- the test: a line planned in dev/BRIEF.md can be added later without renaming or redesigning anything.

Propose 2–3 positioning options that differ in their point of difference, and 2 architecture options, with a recommendation for each. The chosen ones are written into `dev/brand/identity.md`.

---

## Naming (step 2)

Runs when "Branding" is "from naming" (the company name), or when the chosen architecture needs new names for lines or activities (in either mode). Otherwise it's skipped.

**Naming brief:** what each name must do (from the strategy and the architecture), the naming constraints in dev/BRIEF.md, and the name types considered: descriptive, evocative, invented, compound, founder or family, place, Latin or dialect root.

**What a good name must do here**
- Stretch: the company name fits every current and planned line and activity, unless the architecture says otherwise. A name tied to one product ("Saffron…") fails if the company will sell oil.
- Live off-screen: legible on a small curved label, sayable at a market stall, memorable after hearing it once, writable on a delivery note.
- Travel: works in the languages of the export markets in dev/BRIEF.md.

**Process**
1. 3–4 naming territories, each tied to the strategy (e.g. the place, the land, the craft, the family, a feeling).
2. At least 60 candidates across at least 6 name types, each with a one-line rationale.
3. A kill screen: drop names that are famous elsewhere, have rude or unwanted meanings, fail the "said once on the phone" test, or are category clichés.
4. A shortlist of 8–10, each scored 1–5 on memorability, pronunciation, distinctiveness, fit with the strategy and stretch. Show the breakdown, not just a total.
5. A pre-mortem on the top 5: how could this name fail in five years?
6. A recommendation of the top 3, ranked, split between safer and bolder options.

**Checks on the shortlist.** For each name, a table with every check, its method, its result and a link where there is one. A check that couldn't be completed is marked "not verified", never assumed.
- **Language:** meaning, connotations and pronunciation in every storefront language and in the languages of the markets in dev/BRIEF.md; slang or offensive meanings. Say plainly where you're not confident about a language: model knowledge is a first pass only. The top 3 go to a native speaker of each of those languages before the choice is final.
- **Trademarks:** identical and similar marks in the Nice classes of every current and planned line and activity in dev/BRIEF.md, in EUIPO's TMview and WIPO's Global Brand Database, and in the national registers of the markets (use chrome-devtools-mcp: these are JavaScript apps). A conflict in one of those classes removes the name.
- **Geographic names and protected designations:** whether the name uses or evokes a place name or a protected designation (PDO, PGI, …): flag it for the lawyer.
- **Company register:** whether a company already trades under the name in the company's country, if the register can be searched online.
- **Domains:** the domains in the naming constraints (e.g. `.com`, `.it`, the markets' country domains), through RDAP (`https://rdap.org/domain/<domain>`: a 404 means not registered). If a country domain has no RDAP service, use its registry's own lookup, or mark it "not verified".
- **Social handles:** the platforms in dev/BRIEF.md. If the profile page can't be read, mark it "not verified".
- **Search:** what a web search for the name returns: companies in the same categories, unwanted associations.

**Preliminary only.** Every check is preliminary and is labeled so in `dev/brand/naming.md`: before the name is used, a trademark lawyer confirms it, native speakers confirm the language checks, and you register the domains and handles.

---

## Verbal identity (step 3)

- Tone of voice: 3–4 principles derived from the personality, each with a do and a don't example in the default storefront language.
- How the voice flexes by context and audience: label and product description, website, newsletter, social caption, trade price list and sales sheet, visitors at the farm or a fair, customer service.
- The story of the place and the people, in three lengths: one sentence, one paragraph (about 50 words), and an "about us" (about 150 words).
- Tagline: 5 options with rationale, in the default storefront language, with translations for the other storefront and market languages and notes where a translation doesn't carry; one recommendation. The tagline belongs to the company, not to one product.
- Messaging pillars: 3–4, each with its proof points.
- Product naming and descriptors: how lines, products and variants are named and described (following the architecture), with examples.
- Glossary: words we use, words we avoid, how names are written, capitalization and number formats, in each storefront language.

The design phase's UX Writing Guidelines (design step 10) extend this section; they don't redefine it.

---

## Visual identity

**Identity directions (step 4).** 3 clearly distinct directions, each different from the others in at least logo approach, palette and typography. For each direction, one row on the canvas:
- concept and rationale against the strategy;
- logo concept: wordmark and, if the direction has one, a mark or monogram, following the logo-design skill's process (brief, concept, rationale);
- the architecture made visible: how two lines look as one family yet distinct (e.g. color coding, pattern, label layout), with lockups of the company brand with a line;
- palette with indicative values and contrast ratios;
- typography: one or two families, with their source and license (see "Typefaces");
- imagery and graphic devices (patterns, shapes, illustration style);
- applications: labels for a current and a planned line, the storefront hero and a product card on mobile, a sign or a market stall banner, a social post.

End with a comparison artboard: strengths, risks against the strategy and the brief's "What to avoid", and a recommendation. The anti-template rules in `dev/docs/design-spec.md` apply to identity directions too.

**Typefaces.** For each typeface: foundry, source, license, and whether the license covers web embedding, print and logo use. Prefer typefaces from Shopify's font library (check with the Shopify AI Toolkit) or with an open license (SIL OFL). Any typeface that needs a paid license is flagged, with its price, for the client to buy before handoff.

**Color.** Every value in hex, with the primary role of each color, plus print references where the brief puts printed applications in scope (labelled as approximate until a printer proofs them). Contrast ratios come from a script (`node`), never from mental arithmetic. The palette must leave room for text and UI colors that reach WCAG 2.2 AA (`.claude/rules/product-requirements.md`).

---

## Logo (step 5)

The chosen direction's logo, finished with the **logo-design** skill (plugin `logo-design`, see `dev/docs/brand-workflow.md`). Claude delivers the final files.

**Logo system**
- Primary logo (horizontal lockup).
- Secondary logo (stacked or compact), if the brand needs one.
- Mark or monogram, if the direction has one; otherwise the wordmark's initial as a compact version.
- Lockups with product lines or activities, as the architecture defines.
- Color versions: full color, black, white (reversed), and any one-color version the brief's print constraints need.
- Favicon and avatar version: the mark on a solid background, legible at 16 px and in a circular crop.

**Logo files**
- Masters in `dev/brand/logo/`, named `<brand>-<version>.svg` (e.g. `aeris-primary.svg`, `aeris-mark.svg`).
- Plain SVG with a `viewBox`, no fixed `width`/`height`, no embedded raster images, no external references, no `<text>`: type is converted to outlines (e.g. with a dev script that uses opentype.js, a dev dependency in `dev/package.json`; log it in the Decision log). The skill's `svg_audit.py` passes on every master.
- Shapes optically adjusted by hand after outlining: kerning, overshoot, stroke weight at small sizes.
- Only the palette's hex values.
- Exports made from the masters with the skill's `export_variants.py`, into `dev/brand/logo/exports/`: black, white and one-color variants, square, favicon and app icon, PNGs at the sizes the applications need, and the web icon set (`--web-icons`).

**Checks**, shown on the canvas's "Logo" page, with the skill's test sheet as evidence:
- minimum size: legible at 24 px tall on screen, the mark at 16 px (favicon), and at the smallest label size in the brief;
- clear space, as a multiple of a letter or of the mark;
- on light, dark, photographic and textured backgrounds (paper, kraft, glass where the brief has them);
- in one color, and in the print techniques the brief names (stamp, hot foil, screen print on glass, embroidery): shapes that would fill in or break are fixed;
- misuse examples: stretched, recolored, rotated, effects, on busy images, rearranged lockup.

---

## Brand canvas pages

One brand canvas, titled as in dev/BRIEF.md ("Brand canvas title"). Pages:
1. Brand platform: strategy summary (purpose, positioning, values, personality is/is not, audiences). Step 4.
2. Brand architecture: the company brand, its lines and activities, how they relate and how a new line is added. Step 4.
3. Identity directions. Step 4.
4. Logo: the logo system, line lockups, construction, clear space, minimum sizes, color versions, print techniques, misuse. Step 5.
5. Color: palette with hex values, roles, proportions, contrast ratios, line colors if the architecture uses them. Step 6.
6. Typography: families, weights, hierarchy, licenses, fallbacks. Step 6.
7. Imagery & graphic devices: photography art direction (subjects, the place and the people, light, framing, retouching, do and don't), illustration and patterns. Step 6.
8. Voice: tone principles with examples, taglines, story, glossary highlights. Step 6.
9. Applications: label and packaging system across lines, storefront hero and product card on mobile and desktop, social post and profile, email header, and every other touchpoint the brief puts in scope (signage, market stall, trade sales sheet, stationery, vehicles, workwear). Step 6.

Annotations in English; copy in the default storefront language.

**Labels.** Label and packaging layouts leave room for the information the law requires for each product category, as listed by the client. The brand phase designs the system; the producer checks compliance before printing.

---

## Quality criteria

- Every choice traces back to the strategy, and every rejected option has a reason in the Decision log.
- What dev/BRIEF.md says must stay from the current brand is still recognizable.
- Every line planned in dev/BRIEF.md can be added to the architecture, the labels and the logo lockups without redesign.
- The identity works in one color, at 16 px, on a small label, and next to the competitors listed in dev/BRIEF.md without being confused with them.
- No values on the canvas that differ from `dev/brand/identity.md` and `dev/brand/logo/`.

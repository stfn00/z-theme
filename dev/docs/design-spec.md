# Design spec

What the design phase must produce on the canvas. Used only in the design phase: once the design is frozen, the canvas, `dev/design/tokens.json` and the Decision log are the design system.

- The product requirements every artboard must meet (accessibility, responsive, e-commerce UX) are in `.claude/rules/product-requirements.md`, which loads automatically in every session.
- Platform constraints are in `dev/docs/platform.md`.
- If a `/design` request conflicts with this file, the request wins, but the conflict must be flagged in a note on the artboard and logged in the Decision log.

**Scope:** UI/UX design on artboards only.
- No Liquid, theme files, production CSS or JavaScript.
- No framework choices.
- No final pages with real content: the Pages level is reserved for a later phase.

**Language rules**
- Everything about the design system is in English: annotations, specs, labels, token names, component names, notes.
- Only website copy is in the default storefront language from dev/BRIEF.md: UI text, microcopy, buttons, product names and descriptions, sample content.

---

## Principles

- Functional minimalism.
- Visual elegance and refinement.
- Distinctive, recognizable identity.
- Contemporary yet timeless.
- Mobile First, Accessibility First, Content First.
- User-Centered and Inclusive Design.
- Visual and functional consistency.
- Reduced cognitive load.
- Product at the center.
- Easy navigation.
- Optimized purchase experience.
- Balance between aesthetics, usability and conversion.
- No dark patterns.
- Intentional use of whitespace.

Each principle translates into verifiable rules. Example: "Product at the center → in the product card the image takes up at least 70% of the height".

**Anti-template.** Avoid the generic e-commerce theme look:
- no full-screen hero with centered text over a photo as the default solution;
- no cards with soft shadows and the same radius everywhere;
- no decorative gradients;
- no fonts picked out of habit (Inter, Poppins, Montserrat) without a rationale;
- no icons inside colored circles for trust badges, no emoji;
- no AI-design clichés: warm cream background with a terracotta accent, near-black with a single acid or vermilion accent, broadsheet layouts with hairline rules, all-caps labels above every block, middle-dot meta strings, "→" on every link, one highlighted word in a headline;
- numbering (01 / 02 / 03) only when the content really is a sequence.

**Boldness in one place.** Each direction spends its boldness on one element (the type, the imagery, a layout gesture…) and keeps the rest restrained. Remove any decoration that doesn't serve the brief.

Every visual choice needs a rationale tied to the brand.

---

## Foundations

**Colors**
- Primary, secondary, neutral and accent palettes.
- Semantic colors: success, warning, error, info.
- Colors for surfaces, text, borders and dividers, interactive elements.
- Tonal scales and combination rules.
- Clear split between primitive and semantic tokens.
- WCAG 2.2 AA contrast ratios computed numerically and shown next to every swatch.
- **Section color schemes** (modeled on Shopify color schemes): 4–6 schemes, e.g. light, neutral, dark, accent and promo; the chosen set is logged in the Decision log. Each defines background, text, secondary text, borders, links, primary button and secondary button, with verified contrast. Sections use these schemes only.

**Typography**
- Primary and secondary families: fonts from the Shopify font library or with a clear web license, with system fallbacks. One family, or two clearly distinct ones; no third display face.
- Hierarchy: display, H1–H6, body, label, caption, eyebrow/overline.
- Weight, line height, letter spacing.
- Fluid responsive scale, readability rules and line length (body text under 80 characters per line).
- **Commerce typography:**
  - price, sale price and compare-at price;
  - unit price, "from" prices, tax included;
  - tabular figures;
  - currency formats per locale (€ 1.234,56 and $1,234.56).
- Translated strings up to 30–40% longer (the longest language in dev/BRIEF.md).

**Spacing**
- 4pt/8pt modular system (choose and justify).
- Inner and outer spacing, between components and between sections.
- Visual density, vertical rhythm, responsive spacing, intentional whitespace.

**Layout & Grid**
- Container, columns, gutters, margins.
- Breakpoints with explicit values, driven by content.
- Alignment, max content widths.
- Symmetric and asymmetric layouts, section hierarchy.
- Ultrawide support.

**Borders & Elevation**
- Widths, radius, border colors, dividers.
- Shadows, elevation levels, overlay, opacity.
- Rules for using depth.

**Iconography**
- Uniform style, standard sizes, consistent stroke.
- Functional and decorative icons.
- Alignment with text.
- Always paired with a label when the meaning isn't universal.

**Imagery & Art Direction**
- Product and editorial photography.
- Standard aspect ratios, composition, cropping with focal point.
- Image backgrounds.
- Galleries with video and 3D: designed later, when assets exist (D-040); v1 galleries are images only.
- Placeholders for missing images.
- Consistent color treatment; how to handle inconsistent photography.

**Motion & Interaction**
- Functional micro-interactions, feedback.
- Durations, easing.
- Enter/exit, open/close, state transitions.
- Motion hierarchy.
- Reduced-motion alternative.
- No decorative or intrusive animation: no fade-and-slide-up on every section, no hover transition on every card. At most one orchestrated moment (a page-load sequence or a reveal).
- Motion triggered by the user (open, add to cart, confirm) is welcome when it shows what changed.
- **Every motion spec uses exact values**, so it can be built later without reinterpretation:
  - trigger (what starts it);
  - animated properties (prefer transform and opacity);
  - duration in ms;
  - easing as a cubic-bezier or spring value;
  - start and end values;
  - reduced-motion fallback.
- **Choreography** (several elements moving together):
  - stagger in ms;
  - order;
  - maximum total duration.
- **"Do not animate" list:** what should stay static, and why.

---

## Design Tokens

Three tiers:
- **Primitive** (`color.sand.100`)
- **Semantic** (`color.text.primary`, `color.surface.raised`)
- **Component** (`button.primary.background.hover`)

Semantic tokens reference primitives and component tokens reference semantics, never raw values.

Categories:
- colors, typography, spacing, sizing;
- radius, border width, elevation, opacity;
- motion, layout, aspect ratio, z-index.

Hierarchical naming, consistent across all artboards. On artboards, tokens are shown as tables (name → value → reference → usage).

---

## Component inventory

> Pruned in design step 0b against dev/BRIEF.md and dev/docs/platform.md (Decision log D-033 to D-046). Dropped items are listed at the end with their entry; items not designed now are also in "Designed later" in dev/BRIEF.md. **(mapping)** = provided by Shopify or an app: one mapping artboard, see "What a component artboard must show".

**Atoms**
Text, Heading, Icon, Logo, Link, Button, Icon Button, Input, Textarea, Select, Checkbox, Radio Button, Label, Badge, Tag, Chip, Price, Divider, Image, Spinner, Skeleton, Tooltip, Progress Indicator.

**Molecules**
Form Field, Search Input, Quantity Selector, Price Group, Product Badge Group, Product Variant Selector, Breadcrumbs, Pagination, Accordion Item, Tab Item, Navigation Item, Filter Option, Filter Chip, Price Range Filter (hidden in catalog mode), Sort Selector (price sorts hidden in catalog mode), Newsletter Input, Notification / Toast, Product Availability, Delivery Information, Discount Indicator, Free Shipping Progress, Payment Method Group (accelerated checkout buttons: mapping section), Trust Badge Group, Localization Selector.

**Organisms**
- Structure: Announcement Bar, Header, Desktop Navigation, Dropdown Menu, Mobile Navigation, Footer.
- Containers: Modal, Drawer.
- Search: Search Overlay, Predictive Search.
- Consent: Cookie Consent Banner **(mapping)**.
- Product: Product Card, Product Grid, Product Gallery (images only), Product Information, Product Purchase Form, Sticky Add to Cart (mobile; *Richiedi informazioni* in catalog mode), Quick Add, Format Guide (format comparison inside the PDP).
- Request: Request Form (main conversion in catalog mode: type selector, conditional fields, success state).
- Related products: Product Recommendations, Recently Viewed Products, Complementary Products (each with a hidden state when there is nothing to show).
- Collections: Collection Card, Collection Navigation, Collection Filters (price filter hidden in catalog mode), Filter Drawer.
- Cart: Cart Item, Cart Drawer, Cart Summary.
- Content and marketing: Promotional Banner, Hero Section, Editorial Section, Image with Text, Multicolumn Section, How-to-use Steps, Field Calendar, Captioned Gallery, Newsletter Section, FAQ Section, Trust and Benefits Section.

Page placement: Request Form on Organisms – Commerce; How-to-use Steps, Field Calendar and Captioned Gallery on Organisms – Content.

**Templates**
Structure, hierarchy and assembly rules only:
- Homepage.
- Collection List.
- Product Listing Page (PLP).
- Product Detail Page (PDP).
- Search Results.
- Cart (renders the request form in catalog mode, D-013).
- Checkout branding **(mapping)**.
- Customer Account **(mapping)**, commerce mode only.
- Login and Registration **(mapping)**, commerce mode only.
- Contact.
- About.
- Editorial Page.
- Legal and Policy.
- 404.
- Password Page.

**Not in v1**

| Item | Status | Decision |
|---|---|---|
| Switch | Dropped | D-033 |
| Avatar | Dropped | D-034 |
| Color Swatch, Color Swatch Group | Dropped | D-035 |
| Wishlist Button | Dropped | D-036 |
| Gift Card template | Dropped | D-037 |
| Rating Star, Product Rating, Reviews Section | Designed later: commerce switch | D-015, D-038 |
| Blog Listing, Blog Article | Designed later: v1.1 (recipes) | D-039 |
| Product Gallery video and 3D states | Designed later: when assets exist | D-040 |
| Mega Menu | Replaced by Dropdown Menu | D-041 |
| Size / Format Guide, Product Comparison | Replaced by Format Guide | D-042 |

---

## What a component artboard must show

1. Name, atomic level and purpose.
2. Anatomy with numbered parts.
3. Visual hierarchy and dimensions.
4. Variant grid.
5. Matrix of applicable states.
6. Mobile and desktop versions.
7. Content behavior:
   - min and max text;
   - truncation;
   - missing content;
   - 1 item vs. many;
   - long translation.
8. Composition and alignment rules; for molecules and organisms, a "Composed of" list of the components it uses.
9. Spec panel, listing the tokens used.
10. Accessibility notes:
    - role and accessible name;
    - keyboard behavior;
    - focus management;
    - screen reader announcements.
11. Shopify mapping (design only):
    - whether it becomes a section, block or snippet;
    - which settings the merchant can change in the theme editor.
12. Concrete Do / Don't pairs, side by side.

**Short spec.** Static atoms with no interaction or content variation (e.g. Divider, Spinner, Skeleton) show only points 1, 3, 4, 9, 10 and 12.

**Provided by Shopify or an app.** A component the platform renders (e.g. a native cookie banner, an app widget) gets one mapping artboard instead: which of its settings exist and which token feeds each one.

**States to cover where applicable**
- Interaction: Default, Hover, Focus, Focus Visible, Active, Pressed.
- Selection: Selected, Unselected.
- Availability: Disabled, Read Only, Loading.
- Feedback: Success, Warning, Error, Empty.
- Disclosure: Expanded, Collapsed.
- Product: Out of Stock, Unavailable, Pre-order, On Sale.

---

## Artboard conventions

**Frames and layout**
- Mobile frame 390 px, tablet 834 px, desktop 1440 px.
- Templates always come in mobile and desktop versions.
- Every artboard has a header: title, atomic level, one-line purpose.
- One artboard per component or foundation topic.
- **The whole design system lives on one canvas**, split into these pages:
  1. Rebranding
  2. Directions
  3. Foundations
  4. Tokens
  5. Atoms
  6. Molecules
  7. Organisms – Structure
  8. Organisms – Commerce
  9. Organisms – Content
  10. Templates – Commerce
  11. Templates – Content & Account
  12. Guidelines
- Within a page, artboards follow the inventory order. Related artboards are grouped in rows, and each row has a title note.

**Specs and annotations**
- Specs and notes are annotations on the artboard, in a side panel, in English.
- Tokens are referenced by name, never as loose values.

**Content**
- Website copy in the default storefront language, realistic for the brand's category, never lorem ipsum.
- Edge cases always included:
  - very long product name;
  - 6-digit price;
  - 0 reviews;
  - the largest number of variants in the catalog (30+ if the brief has no figure);
  - missing image;
  - translation into the longest language in dev/BRIEF.md.

**Microcopy**
- Written from the shopper's point of view, in active voice ("Save changes", not "Submit").
- One name per action across the whole flow (if the button says "Add to cart", the feedback says "Added to cart").
- Sentence case for buttons and headings, unless the direction decides otherwise.
- Error messages say what went wrong and how to fix it, without apologizing.

**Choice notes**
- Where there are alternatives, a note explains the trade-offs.

---

## Quality criteria

**Tokens and contrast**
- Every value comes from a token: no magic numbers.
- Every planned color pair has its contrast computed; none falls below the threshold.

**Completeness**
- Every component artboard covers all 12 points of the spec (or the short spec), or states "not applicable".

**Do / Don't**
- Specific to the component and the e-commerce context, not generic rules.

**Consistency**
- Identical naming across all artboards and this file.
- English for the system, the storefront language only for website copy.

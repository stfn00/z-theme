# Platform

Shopify constraints and platform decisions: what we use from Shopify, the browser or a library instead of building it. Platform decisions are numbered P1, P2…; Decision log entries are D-001, D-002….

**Status:** proposed defaults from the kit, last verified 2026-12. Re-verify and approve them in design step 0a, then replace this line with "Approved on YYYY-MM-DD".

Any new runtime library or app needs an entry here before it's used.

## Principle: platform first

Before building anything, check in this order:
1. **Shopify:** Liquid, theme APIs, admin settings, Shopify's own apps.
2. **The browser:** native HTML, CSS and JavaScript (Baseline features).
3. **A small, focused library:** only with an entry in this file.
4. **Dev tools:** allowed when listed here. They never ship to the store.

Build from scratch only what *is* the design: the UI of atoms, molecules and organisms, on top of native elements.

---

## Shopify constraints

> To be verified against current official documentation in design step 0a.

**Theme structure**
- Modular sections and composable blocks (Online Store 2.0), reusable.

**Catalog**
- Products with and without variants, collections and subcategories.
- Metafields and metaobjects.

**Search and filters**
- Dynamic filters: list, swatch, price range, boolean.
- Predictive Search.

**Pricing and purchase**
- Sale and compare-at prices, promotions, unit prices.
- Gift cards.
- Subscriptions and in-store pickup, if planned.

**International markets**
- Multiple currencies and languages.
- Content of variable length.

**Third-party apps**
- Reviews, wishlist and subscriptions often come from apps: provide slots and neutral styling for their widgets.

**Shopify-controlled styling**
- Accelerated checkout buttons (Shop Pay, Apple Pay…) have largely fixed styling: design the purchase form around them.

**Checkout and customer accounts**
- Hosted by Shopify, with customization limited to the branding the plan allows.
- Specify which tokens (colors, fonts, radius, logo) apply there.

---

## Platform decisions

| # | Area | Decision | Notes |
|---|---|---|---|
| P1 | Cookie consent | **Shopify native cookie banner** (Admin › Settings › Customer privacy). No custom banner. | Only colors and texts can be customized. The Cookie Consent Banner gets a mapping artboard instead of a full design: token colors → native banner settings, and "Reject" must stay as prominent as "Accept". |
| P2 | Country and language suggestion | **Shopify's native redirection** (Settings › Domains: automatic domain redirection and automatic browser language redirection). With an EU top-level domain, a **third-party geolocation app** instead, which asks before redirecting. | Shopify's own Geolocation app was shut down on 2025-03-24. Shopify says stores with an EU top-level domain still need a consent-based approach, hence the app. The theme's Localization Selector (native `localization` form) stays in both cases. Drop this row for single-market stores. |
| P3 | Newsletter | **Native Shopify form** (`{% form 'customer' %}`), with marketing consent stored in Shopify. | Double opt-in is configured in the admin. Back-in-stock signup, if needed, comes from the email marketing app. |
| P4 | Popover positioning | **No Floating UI.** | Popover API + native CSS anchor positioning, supported by the main browsers in P6 (at 2026-12: Safari 26+, Firefox 147+, Chrome/Edge 125+). A minimal `@supports` fallback (below the trigger, full width on mobile) covers the rest, such as partial implementations in Samsung Internet. |
| P5 | Tokens → CSS | **Style Dictionary v5** (dev dependency, Node.js 22+). | Reads `dev/design/tokens.json` (DTCG) and generates the token CSS. Custom transforms for mobile/desktop pairs and `clamp()`. |
| P6 | Browser support | **Shopify's theme browser requirements** (see below). | Layout, browsing and purchase must work in every listed browser. Older versions aren't supported. |
| P7 | Tracking and analytics | **Shopify Customer Events:** app pixels, or custom pixels (Settings › Customer events) for tools without an app (e.g. GTM). No tracking `<script>` in theme files. | Pixels follow the visitor's consent from the cookie banner and also receive checkout events, which theme scripts can't see. Google Consent Mode is set inside the custom pixel. |
| P8 | Structured data | **One JSON-LD snippet** for Product (with Offer per variant), Organization, BreadcrumbList and Article, rendered from Liquid. | `priceCurrency` from `cart.currency.iso_code`, not the shop currency; `price` as a plain decimal (`price \| divided_by: 100.0`), never `money_without_currency`, which breaks in comma-decimal locales. Same output on mobile and desktop. Check in step 0a whether Shopify now offers a Liquid filter that generates it. |
| P9 | JavaScript and CSS build | **No build step.** Plain ES modules in `assets/` loaded with `type="module"`, resolved through one import map in `theme.liquid`; `modulepreload` for modules needed above the fold; one module per custom element, loaded only by the section that uses it. No bundler, no TypeScript: type checking through `// @ts-check` and JSDoc. CSS uses cascade layers, e.g. `@layer tokens, base, components, utilities`. | Matches Skeleton and keeps the theme editable in Shopify's code editor. The only generated file is the token CSS (P5). Layers keep app-widget CSS from overriding theme styles by accident. **Revisit if** a runtime npm dependency is approved, or the PDP's JavaScript exceeds 50 KB compressed. |
| P10 | Product data model | **Metafields** for facts that belong to one product (e.g. harvest date, ingredients). **Metaobjects** for entities shared across products (e.g. producers, certifications, allergens). | Definitions (namespace.key, type, validation, which template shows them) are listed in `dev/docs/data-model.md`, drafted in design step 0a from the product information in dev/BRIEF.md, and created in the admin before Phase 4b. |

## Browser support (P6)

| Platform | Browser | Supported releases |
|---|---|---|
| Desktop | Chrome | Latest 3 |
| Desktop | Firefox | Latest 3 |
| Desktop | Edge | Latest 2 |
| Desktop | Safari (macOS) | Latest 2 |
| Mobile | Safari (iOS) | Latest 2 (at 2026-12: Safari 26 and 27) |
| Mobile | Chrome (Android and iOS) | Latest 3 |
| Mobile | Samsung Internet | Latest 2 |
| In-app | Webviews of the social platforms that send traffic (dev/BRIEF.md), e.g. Instagram, Facebook, Pinterest | Latest release, Android and iOS |

Rules:
- A CSS or JavaScript feature not available in **all** these releases needs an `@supports` or feature-detection fallback that keeps browsing and purchase working.
- Purely visual enhancements (e.g. `text-wrap: pretty`) may simply degrade.
- If a social platform is a main traffic source in dev/BRIEF.md, its in-app browser is tested on every phase that touches the purchase flow.

## Native platform features to use (no library)

### Browser

**Support** says how to treat each feature under P6. Re-check it in design step 0a:
- **Everywhere:** available in every supported release; use it freely.
- **Needs fallback:** core to browsing or purchase but not available everywhere; add an `@supports` or feature-detection fallback.
- **Enhancement only:** purely visual; without it the page still works, so no fallback.

| Need | Use | Support |
|---|---|---|
| Layout and grids | CSS Grid, subgrid, container queries | Everywhere |
| Modal, drawer | `<dialog>` with `showModal()`, `::backdrop`, `inert` | Everywhere |
| Dropdown, mega menu, toggletip | Popover API | Everywhere |
| Positioning popovers next to their trigger | CSS anchor positioning (P4) | Needs fallback |
| Accordion | `<details>` / `<summary>` | Everywhere |
| Accordion open/close animation | `::details-content` | Enhancement only |
| Sort selector, selects | Native `<select>` | Everywhere |
| Styled select menu | `appearance: base-select` | Enhancement only |
| Gallery, carousels | CSS scroll-snap + prev/next buttons | Everywhere |
| Enter/exit animations | CSS transitions, `@starting-style`, Web Animations API | Enhancement only |
| Page transitions, scroll-linked reveals | Cross-document View Transitions, scroll-driven animations (`animation-timeline`) | Enhancement only |
| Form validation | Constraint Validation API + localized messages via `aria-describedby` | Everywhere |
| Sticky add to cart, reveals | IntersectionObserver | Everywhere |
| Dates, numbers, relative times in JavaScript | `Intl` APIs (`DateTimeFormat`, `NumberFormat`, `RelativeTimeFormat`) with the storefront locale | Everywhere |
| Recently viewed products | Product handles in `localStorage` (wrapped in `try`: it can be unavailable in private modes and in-app browsers), rendered through the Section Rendering API | Everywhere |

### Shopify

| Need | Use |
|---|---|
| Cart | Cart API + Section Rendering API |
| Search | Predictive Search API |
| Recommendations | Product Recommendations API |
| Filters and sorting | `filter.*` and `sort_by` URL parameters (Search & Discovery) |
| Country and language selector | `{% form 'localization' %}` (P2) |
| Customer account in the header | `<shopify-account>` component |
| Accelerated checkout buttons | Shopify's buttons (`payment_button`), styled only through their CSS properties |
| Images | `image_url` / `image_tag` with `widths` and `sizes` |
| Video and 3D in the gallery | `video_tag`, `external_video_tag`, `model_viewer_tag` |
| Fonts | `font_face` / `font_url` from the Shopify font library |
| Prices | `money` filters and `unit_price_with_measurement` |
| Content translation | Translate & Adapt app; theme strings in `locales/` |

### Do not use

- `localStorage` or cookies for the cart: the Cart API is the only source of truth.
- Price formatting in JavaScript: prices come from the `money` filters, rendered by Liquid or the Section Rendering API.
- CSS-only carousel controls (`::scroll-button()`, `::scroll-marker`): not available in every supported browser, and the buttons are the only way to navigate on desktop.
- Hand-built accelerated checkout buttons or payment logos that imitate Shopify's.

## Rejected (for now)

| Option | Why |
|---|---|
| Stylelint | Most theme CSS lives in Liquid files (`{% stylesheet %}`), which Stylelint can't read reliably. The no-raw-values rule is enforced by `dev/scripts/check-raw-values` in the pre-commit hook instead (written in Phase 1). |
| Prettier | Not adopted: formatting isn't a quality risk, and liquid-lsp already catches errors. |
| Playwright | Not adopted. QA uses theme check, the Shopify AI Toolkit and chrome-devtools-mcp. axe-core runs without Playwright: it is injected into the preview through chrome-devtools-mcp in Phase 7. |
| Lighthouse CI | Not adopted: the `shopify theme dev` preview doesn't reflect real-world performance. Lighthouse runs manually through chrome-devtools-mcp in Phase 7; after launch, real Core Web Vitals come from Shopify's web performance reports in the admin. |
| Floating UI | Not needed: native anchor positioning plus a minimal CSS fallback covers every supported browser (P4 and P6). |
| CSS frameworks (Tailwind, Bootstrap) | They conflict with the token system. |
| Swiper, jQuery | Too heavy for what scroll-snap and native APIs already do. |
| Alpine.js | Conflicts with the custom-elements approach (P9). |
| Bundlers and preprocessors (Vite, webpack, Sass, TypeScript) | See P9. |
| Page builder apps (PageFly, GemPages, Shogun, …) | They generate their own markup and CSS, ignore the tokens and color schemes, and add page weight. Theme sections and blocks cover the same need. |
| Google Fonts from Google's CDN | Loading fonts from Google sends visitors' IP addresses to a third party, which a German court found in breach of the GDPR in 2022. Fonts come from the Shopify font library, or are uploaded to `assets/` with a web license. |
| Animation libraries (GSAP, Motion) | CSS transitions and the Web Animations API cover the motion specs on the canvas's Foundations page, and the animation skills work on those. |
| Icon fonts and icon libraries (Font Awesome, …) | Icons are SVG snippets in the theme. An icon font loads hundreds of glyphs to use a few dozen, and is less accessible. |
| Headless (Hydrogen) | Outside the scope of this kit, which is built on a Liquid theme. |
| Custom cookie banner, CMP app | See P1. Google Consent Mode runs through the native banner and custom pixels (P7). Revisit if a legal or advertising requirement needs something the native banner can't do, e.g. per-vendor consent (IAB TCF); check this in design step 0a. |

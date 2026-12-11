# Platform

Shopify constraints and platform decisions: what we use from Shopify, the browser or a library instead of building it. Platform decisions are numbered P1, P2…; Decision log entries are D-001, D-002….

**Status:** Approved on 2026-12-10 (design step 0a; Decision log D-001 to D-014).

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

> Verified on 2026-12-10 for the plan in dev/BRIEF.md, against shopify.dev (through the Shopify AI Toolkit) and help.shopify.com. Statements marked *not stated* were not found in the docs and must be checked in the admin before relying on them.

**Theme structure**
- Modular sections and composable blocks (Online Store 2.0), reusable.
- Shopify injects speculation rules and, when needed, the `es-module-shims` polyfill for import maps; the theme must not load its own copy. ([platform performance](https://shopify.dev/docs/storefronts/themes/best-practices/performance/platform))

**Catalog**
- Products with and without variants, collections and subcategories.
- Metafields and metaobjects (definitions in `dev/docs/data-model.md`, see P10).
- Unit prices: set per variant in the admin, shown with `unit_price_with_measurement`; available only to stores located in the EU or Switzerland. Grams (`G`) is a supported unit. ([changelog](https://shopify.dev/changelog/posts/new-liquid-filter-for-displaying-unit-prices), [filter](https://shopify.dev/docs/api/liquid/filters/unit_price_with_measurement), [unit pricing](https://help.shopify.com/en/manual/products/details/product-pricing/unit-pricing))
- No native "lowest price in the previous 30 days" field: the EU price rule needs a stored value (see `dev/docs/data-model.md`).
- Reviews: product rating apps write the standard `reviews.rating` and `reviews.rating_count` metafields and the standard product review metaobject; themes read those. Shopify's own Product Reviews app is no longer available on the App Store. ([standard definitions](https://shopify.dev/docs/apps/build/metafields/list-of-standard-definitions), [review metaobject](https://shopify.dev/docs/apps/build/metaobjects/standard-review-metaobject), [app listing](https://apps.shopify.com/product-reviews))
- Structured data: the `structured_data` filter outputs a schema.org `Product` (or `ProductGroup` when the product has variants) or `Article`, filled from admin data, with no parameters. ([filter](https://shopify.dev/docs/api/liquid/filters/structured_data))

**Search and filters** (Search & Discovery)
- Standard filters: availability, category, price, product type, tags, vendor. Custom filters: product options, product/variant/category metafields (single line text, integer, decimal, true/false, metaobject reference). ([filters](https://help.shopify.com/en/manual/online-store/search-and-discovery/filters), [storefront filtering](https://shopify.dev/docs/storefronts/themes/navigation-search/filtering/storefront-filtering))
- Limits: 25 filters per store; up to 100 values displayed per filter; collections over 5,000 products show no filters; filters use AND between groups, OR between values.
- Predictive Search API and `sort_by` URL parameters (manual, best-selling, title, price, created).

**Pricing and purchase**
- Sale and compare-at prices, promotions, unit prices (above).
- Gift cards.
- Subscriptions and in-store pickup: not planned (dev/BRIEF.md).
- Gift message: no native checkout field. Cart attributes (key/value pairs set from the cart, carried to the order) and the cart note are the theme-side options. ([cart attributes](https://shopify.dev/docs/api/storefront/2026-07/objects/Attribute))

**International markets**
- Up to 20 languages on Basic; language URLs use subfolders such as `/en/`. Market count and currency count per plan: *not stated*. ([language requirements](https://help.shopify.com/en/manual/international/languages/requirements))
- Automatic redirection (Online Store › Preferences): country/region (geolocation) and language (browser language). Visitors from the EU on an EU country-code domain (including `.it`) are not redirected by country. Shopify's Geolocation app was shut down on 2025-03-24; Shopify says EU-ccTLD stores that need consent-based localization must use a third-party app. ([automatic redirection](https://help.shopify.com/en/manual/international/automatic-redirection), [geolocation](https://help.shopify.com/en/manual/international/geolocation))
- Automatic country detection (pre-selecting the market) is Shopify Plus only; the Ajax "browsing context suggestions" approach requires more than one market. ([theme Markets](https://shopify.dev/docs/storefronts/themes/markets), [localization discovery](https://shopify.dev/docs/storefronts/themes/markets/localization-discovery))
- Market-specific theme content in the primary language renders only on plans that include market-specific theme customization; translations render on every plan. ([theme Markets](https://shopify.dev/docs/storefronts/themes/markets))
- Shipping is restricted by the zones in shipping profiles (shipping options by market are in early access). ([shipping options](https://help.shopify.com/en/manual/fulfillment/setup/shipping-options))
- Translate & Adapt is installed automatically when a language is added; AI translations with weekly auto-sync. ([Translate & Adapt](https://help.shopify.com/en/manual/international/languages/translate-adapt-app))
- Content of variable length.

**Third-party apps**
- Reviews, wishlist and subscriptions come from apps: provide slots and neutral styling for their widgets.

**Shopify-controlled styling**
- Accelerated checkout buttons are styled only through CSS custom properties: `--shopify-accelerated-checkout-button-block-size` (25–55 px; default 44 px on product pages), `…-button-inline-size` (cart only), `…-button-border-radius` (default 0 on product pages, 4 px on cart), `…-button-box-shadow`, and the loading skeleton's background and opacity. Brand colors and labels stay Shopify's. ([accelerated checkout](https://shopify.dev/docs/storefronts/themes/pricing-payments/accelerated-checkout))
- `<shopify-account>` is styled through its CSS variables (accent, background, text, body font, dialog position). ([shopify-account](https://shopify.dev/docs/api/storefront-web-components/components/shopify-account))
- Native cookie banner: colors, position, content (texts) and regions are set in Settings › Customer privacy; no theme-editor or CSS styling *stated*. Default regions: UK and EEA when they have active markets. It is shown on the storefront, cart, checkout and customer account pages, and governs Shopify tools and Shopify pixels; manually installed third-party cookies or pixels may need a third-party banner or custom logic. Google Consent Mode, IAB TCF and plan availability: *not stated*. ([privacy settings](https://help.shopify.com/en/manual/privacy-and-security/privacy/customer-privacy-settings/privacy-settings))
- Theme editor color schemes: a `color_scheme_group` setting defines the scheme fields; `role` mappings drive the editor preview (background, text, primary and secondary button, their borders). A `color_palette` setting (2–20 named colors) can limit merchant color pickers to brand colors. ([input settings](https://shopify.dev/docs/storefronts/themes/architecture/settings/input-settings), [color system](https://shopify.dev/docs/storefronts/themes/best-practices/design/color-system))
- Fonts: the `font_picker` setting offers the Shopify font library and system fonts (`system_ui_n4`, `sans_serif_n4`, `serif`, `mono`); fonts not in the library are self-hosted in `assets/`. ([fonts](https://shopify.dev/docs/storefronts/themes/architecture/settings/fonts), [self-host](https://shopify.dev/docs/storefronts/themes/best-practices/performance/self-host-web-fonts), [system fonts](https://shopify.dev/docs/storefronts/themes/best-practices/performance/use-system-fonts))

**Checkout and customer accounts**
- Hosted by Shopify. On Basic, branding is set in the checkout and accounts editor: logo (left, center or right, width in px), header background and accent, main background, accent and button colors, order-summary background, accent and image, error color, a color palette, and heading and body fonts chosen from a list. Background images in the header and main area were removed on 2026-02-05. Corner radius, button shape and custom fonts are *not stated* for Basic; the Checkout and Accounts Configuration API (full design tokens) is Plus only. ([checkout style](https://help.shopify.com/en/manual/checkout-settings/customize-checkout-configurations/checkout-style), [configuration API](https://shopify.dev/docs/apps/build/checkout/styling/checkout-and-accounts-configuration))
- Tokens that apply there: logo, the colors above, and the two fonts (pick theme fonts that exist in the checkout font list).
- Checkout UI extensions on the information, shipping and payment steps are Plus only. On Basic, apps can add UI only on the Thank you and Order status pages and in customer accounts; Checkout Blocks is available with restrictions. ([technologies](https://shopify.dev/docs/apps/build/checkout/technologies), [checkout apps](https://help.shopify.com/en/manual/checkout-settings/customize-checkout-configurations/checkout-apps))
- Native checkout fields: company name and company VAT number (EU/UK cross-border reverse charge only). For an Italian store shipping to Italy, *Codice Fiscale* and *PEC* fields are active by default, optional for the buyer, and can't be turned off; if filled, the merchant must issue an invoice. No native *Partita IVA* or SDI code field. ([form options](https://help.shopify.com/en/manual/checkout-settings/checkout-form-options), [international considerations](https://help.shopify.com/en/manual/international/shipping/international-considerations))
- Customer accounts: legacy accounts were deprecated on 2026-02-26; account, login, registration, orders and addresses pages are rendered by Shopify, share the checkout branding (with per-page logo and color overrides), and the theme only adds `<shopify-account>` to the header. ([deprecation](https://shopify.dev/changelog/posts/legacy-customer-accounts-are-deprecated), [templates](https://shopify.dev/docs/storefronts/themes/architecture/templates), [account component](https://shopify.dev/docs/storefronts/themes/customer-engagement/account-component), [customize accounts](https://help.shopify.com/en/manual/customers/customer-accounts/customize-customer-accounts/customize))

**Apps in dev/BRIEF.md**
- Contact form (`{% form 'contact' %}`): extra `contact[...]` inputs are allowed; submissions are emailed to the store's sender address; the subject line can't be changed. Conditional fields are theme markup and JavaScript. ([theme contact form](https://shopify.dev/docs/storefronts/themes/customer-engagement/add-contact-form), [help](https://help.shopify.com/en/manual/online-store/themes/customizing-themes/add-contact-page))
- Shopify Email (App Store listing now titled "Shopify Messaging"): first 10,000 emails a month free, then from USD 1 per 1,000; works with Shopify Forms. Double opt-in: *not stated* on these pages. ([listing](https://apps.shopify.com/shopify-email))
- Shopify Shipping: available for stores shipping from Italy, with BRT, Poste Italiane and DHL Express. Poste Italiane is domestic only, at rates from Shopify's own account (no merchant contract); identity verification may be required. ([carriers](https://help.shopify.com/en/manual/shipping/shopify-shipping/shipping-labels/shipping-carriers/poste-italiane))
- Product reviews: no Shopify-made app; a third-party app is chosen at the commerce switch (see Reviews above).
- Italian e-invoicing (SDI): no native feature; needs an app. On Basic it can't add fields to the checkout steps (see above).
- Gift message at checkout: not possible on Basic (see Pricing and purchase).

---

## Platform decisions

| # | Area | Decision | Notes |
|---|---|---|---|
| P1 | Cookie consent | **Shopify native cookie banner** (Admin › Settings › Customer privacy). No custom banner. | Only colors and texts can be customized. The Cookie Consent Banner gets a mapping artboard instead of a full design: token colors → native banner settings, and "Reject" must stay as prominent as "Accept". |
| P2 | Language selection | **No automatic redirection and no geolocation app.** One market; the theme's Localization Selector (native `localization` form) offers the storefront languages in dev/BRIEF.md. | Country redirection does nothing with one market, and EU visitors on an EU country-code domain aren't redirected by country anyway. Shopify's Geolocation app was shut down on 2025-03-24, and browsing-context suggestions need more than one market. Revisit if a second market is added. |
| P3 | Newsletter | **Native Shopify form** (`{% form 'customer' %}`), with marketing consent stored in Shopify. | Double opt-in is configured in the admin. Back-in-stock signup, if needed, comes from the email marketing app. |
| P4 | Popover positioning | **No Floating UI.** | Popover API + native CSS anchor positioning, Baseline since January 2026 (MDN). A minimal `@supports` fallback (below the trigger, full width on mobile) covers the rest, such as Samsung Internet, which Baseline doesn't track. |
| P5 | Tokens → CSS | **Style Dictionary v5** (dev dependency, Node.js 22+). | Reads `dev/design/tokens.json` (DTCG) and generates the token CSS. Custom transforms for mobile/desktop pairs and `clamp()`. |
| P6 | Browser support | **Shopify's theme browser requirements** (see below). | Layout, browsing and purchase must work in every listed browser. Older versions aren't supported. |
| P7 | Tracking and analytics | **Shopify Customer Events:** app pixels, or custom pixels (Settings › Customer events) for tools without an app (e.g. GTM). No tracking `<script>` in theme files. | Pixels follow the visitor's consent from the cookie banner and also receive checkout events, which theme scripts can't see. Google Consent Mode is set inside the custom pixel. |
| P8 | Structured data | **One JSON-LD snippet** for Product, Organization and BreadcrumbList, rendered from Liquid. Product has no Offer in catalog mode and one Offer per variant in commerce mode. | `priceCurrency` from `cart.currency.iso_code`, not the shop currency; `price` as a plain decimal (`price \| divided_by: 100.0`), never `money_without_currency`, which breaks in comma-decimal locales. Same output on mobile and desktop. Shopify's `structured_data` filter always outputs offers with prices and takes no parameters, so it can't serve catalog mode; reconsider it for Product at the commerce switch. No Article: no blog in v1. |
| P9 | JavaScript and CSS build | **No build step.** Plain ES modules in `assets/` loaded with `type="module"`, resolved through one import map in `theme.liquid`; `modulepreload` for modules needed above the fold; one module per custom element, loaded only by the section that uses it. No bundler, no TypeScript: type checking through `// @ts-check` and JSDoc. CSS uses cascade layers, e.g. `@layer tokens, base, components, utilities`. | Matches Skeleton and keeps the theme editable in Shopify's code editor. The only generated file is the token CSS (P5). Layers keep app-widget CSS from overriding theme styles by accident. **Revisit if** a runtime npm dependency is approved, or the PDP's JavaScript exceeds 50 KB compressed. |
| P10 | Product data model | **Metafields** for facts that belong to one product (e.g. net weight, servings, tasting notes; never the harvest year, see dev/BRIEF.md). **Metaobjects** for entities shared across products (e.g. producers, certifications, allergens). | Definitions (namespace.key, type, validation, which template shows them) are listed in `dev/docs/data-model.md`, drafted in design step 0a from the product information in dev/BRIEF.md, and created in the admin before Phase 4b. |

## Browser support (P6)

| Platform | Browser | Supported releases |
|---|---|---|
| Desktop | Chrome | Latest 3 |
| Desktop | Firefox | Latest 3 |
| Desktop | Edge | Latest 2 |
| Desktop | Safari (macOS) | Latest 2 |
| Mobile | Safari (iOS) | Latest 2 |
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
| Dropdown, mega menu, toggletip | Popover API (`auto` and `manual`; not `hint`, unverified) | Everywhere |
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
| Custom cookie banner, CMP app | See P1. Google Consent Mode runs through the native banner and custom pixels (P7). Revisit if a legal or advertising requirement needs something the native banner can't do, e.g. per-vendor consent (IAB TCF). Checked 2026-12-10: Shopify's docs don't state Google Consent Mode or TCF support for the native banner; confirm in the admin before any tracking is added. |

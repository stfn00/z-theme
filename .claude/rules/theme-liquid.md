---
paths:
  - "layout/**"
  - "sections/**"
  - "blocks/**"
  - "snippets/**"
  - "templates/**"
  - "config/**"
  - "locales/**"
---

# Theme conventions: Liquid, templates, settings and locales

Loads automatically when Claude works on these files. Phase 0 completes it after reading the Skeleton theme; until then, these rules apply.

**Values**
- No raw values in Liquid: no hex, px or ms outside the generated token CSS. `dev/scripts/check-raw-values` enforces it in the pre-commit hook.

**Colors**
- Sections use the color schemes defined in `dev/design/tokens.json` through the `color_scheme` setting, never free color pickers.

**Mapping from the canvas**
- Each artboard's "Shopify mapping" decides whether a component becomes a snippet, a theme block or a section, and which theme editor settings it exposes.

**Markup**
- Semantic HTML, progressive enhancement.
- Accessibility exactly as specified on the artboards and in `.claude/rules/product-requirements.md`.

**Snippets and app blocks**
- Every snippet documents its parameters with LiquidDoc (`{% doc %}`).
- Widgets from the apps in `dev/BRIEF.md` (e.g. reviews, subscription plan selector) render through `@app` block slots styled only with theme tokens.

**Storefront strings**
- Storefront copy lives in `locales/` only, never hard-coded in Liquid.
- One locale file per storefront language in `dev/BRIEF.md`; the default language is the `.default.json` file.

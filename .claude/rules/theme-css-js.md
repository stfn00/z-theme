---
paths:
  - "assets/**"
---

# Theme conventions: CSS and JavaScript

Loads automatically when Claude works on these files. Phase 0 completes it after reading the Skeleton theme; until then, these rules apply.

**Values**
- No raw values: no hex, px or ms outside the generated token CSS. `dev/scripts/check-raw-values` enforces it in the pre-commit hook.
- The token CSS is generated from `dev/design/tokens.json` by Style Dictionary (config in `dev/scripts/`); never edit it by hand.
- Custom property names follow the token names, with dots as hyphens (`--color-text-secondary`).

**CSS**
- Cascade layers, in the order set in `layout/theme.liquid` (`dev/docs/platform.md`, P9).
- Popovers use native CSS anchor positioning with a minimal `@supports` fallback (P4); no positioning library.

**JavaScript**
- Vanilla JavaScript with custom elements, no frameworks.
- One ES module per custom element, resolved through the import map and loaded only by the section that uses it (P9).
- `// @ts-check` and JSDoc in every module; typescript-lsp reports the errors.

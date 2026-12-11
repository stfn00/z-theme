# Data model

Metafield and metaobject definitions (P10 in `dev/docs/platform.md`). Values come from dev/BRIEF.md; this file lists only the structure. Definitions are created in the admin before theme Phase 4b.

**Status:** approved on 2026-12-10 (design step 0a, D-010).

## Rules

- Namespace `custom` for every definition the merchant creates in the admin. Standard namespaces (`reviews.*`) are written by apps, never by hand.
- Text that customers read is translatable (Translate & Adapt); numbers and references are not.
- **Not stored anywhere:** harvest year or harvest date (dev/BRIEF.md, "No harvest year on the storefront"), analysis values, the certificate. The lot number and best-before date stay on the physical label.
- Use native fields before metafields: price, compare-at price, unit price (total measurement and reference unit, in grams), variant image, SEO title and description, variant weight (shipping weight only).
- The sales mode (`catalog | commerce`) is a theme setting, not data.

## Metaobjects

### `producer` — the food business operator

One entry. Shown on the product page (mandatory food information, EU Reg. 1169/2011) and in the footer.

| Field | Type | Validation | Translatable |
|---|---|---|---|
| `name` | single_line_text_field | required | no |
| `address` | multi_line_text_field | required | no |
| `vat_number` | single_line_text_field | required; regex `^[0-9]{11}$` | no |

### `quality_grade` — the lab grade

One entry today. Referenced by the product and by the *Qualità* page.

| Field | Type | Validation | Translatable |
|---|---|---|---|
| `label` | single_line_text_field | required, max 60 chars (e.g. *ISO 3632 Categoria I*) | yes |
| `tested_by` | single_line_text_field | required (protocol and lab, e.g. UNIMONT, University of Milan) | yes |
| `summary` | rich_text_field | max 600 chars: what the grade means, no analysis values | yes |
| `page` | page_reference | optional: the *Qualità* page | no |
| `is_current` | boolean | required | no |

`is_current` is the switch that dev/BRIEF.md asks for ("show *Categoria I* only while it is backed by a current analysis"): when false, no template shows the grade.

## Product metafields

| Key | Type | Validation | Translatable | Shown in |
|---|---|---|---|---|
| `custom.producer` | metaobject_reference → `producer` | required | no | PDP, mandatory information block |
| `custom.quality_grade` | metaobject_reference → `quality_grade` | optional | no | PDP (quality block), product card badge, *Qualità* page; hidden when `is_current` is false |
| `custom.origin` | single_line_text_field | required, max 80 chars | yes | PDP (key facts) |
| `custom.tasting_notes` | multi_line_text_field | max 300 chars | yes | PDP |
| `custom.how_to_use` | list.multi_line_text_field | 1–5 items, each max 200 chars | yes | PDP (numbered steps), *Come si usa* page (reads the product through a section setting) |
| `custom.storage` | multi_line_text_field | max 300 chars | yes | PDP, *Come si usa* page |
| `custom.allergens` | single_line_text_field | required, max 80 chars (*nessuno* today) | yes | PDP, mandatory information block |

Ingredients and nutrition table: not stored. Dev/BRIEF.md gives no ingredient list beyond the product itself, and the nutrition table isn't mandatory for spices.

## Variant metafields

| Key | Type | Validation | Translatable | Shown in |
|---|---|---|---|---|
| `custom.net_weight` | weight | required, unit g, min 0.1 | no | PDP (net quantity), product card, variant selector |
| `custom.servings_max` | number_integer | required, min 1 | no | PDP (*fino a N porzioni*), variant selector, product card, *Come si usa* page |
| `custom.flowers_approx` | number_integer | required, min 1 | no | PDP (*circa N fiori*) |
| `custom.lowest_price_30d` | money | optional | no | PDP and product card, commerce mode only, when the variant is on sale (EU 30-day lowest price) |

- `servings_max` and `flowers_approx` are stored, not computed, so the copy matches the label exactly. Rule for entering them: dev/BRIEF.md (0.04 g per portion; about 150 flowers per gram).
- `lowest_price_30d` has no native Shopify source: who updates it (by hand or with an app) is decided before the commerce switch. When it is empty on a discounted variant, the theme shows no discount.

## Standard metafields (written by apps, commerce mode)

| Key | Type | Written by | Shown in |
|---|---|---|---|
| `reviews.rating` | rating | the reviews app chosen at the commerce switch | PDP, product card |
| `reviews.rating_count` | number_integer | same | PDP, product card |

## Search & Discovery filters

None in v1: the *Zafferano* collection holds one product. If filters are added later, `custom.net_weight` is not filterable (weight type); filter on the format variant option instead.

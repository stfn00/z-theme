# BRIEF.md — Project brief

The only file filled in per client. Every other file in the kit refers to the values here: never copy them into prompts, rules or code.

The more precise this brief is, the less generic the design will be. Write in English; quote storefront copy in its own language.

---

## Project values

| Key | Value |
|---|---|
| Branding | **from naming.** The farm is rebranding: from a saffron brand to a farm brand that also sells olive oil and, later, more products. See "Branding" below. |
| Brand name | (empty: brand step 2 fills it.) Today: the company is *Azienda Agricola Iachetta*; the saffron is sold as *Zafferano del Taburno*. What the saffron line is called after the rebrand is decided by the brand architecture (brand step 1). |
| Legal entity | Azienda Agricola Iachetta, Via Fontana 14, Montesarchio (BN). P.IVA 01631550629. Shown in the footer as today. |
| Canvas title | `<Brand name> Design System` |
| Brand canvas title | `<Brand name> Brand Identity` |
| Storefront languages | default: Italian (it); others: English (en) |
| Longest language (length tests) | Italian |
| Markets | Italy (primary) |
| Currencies | EUR |
| Domains | Today: `zafferanodeltaburno.it` (live). The company domain comes from the naming (brand step 2). `zafferanodeltaburno.it` keeps its traffic: it redirects to the new domain, or to the saffron line on it (decided with the architecture, brand step 1). Add English as a subfolder (`/en/`). `.it` is an EU country-code domain, so check P2 in dev/docs/platform.md. The old WordPress is not accessible, but the client can log in to the domain registrar, so DNS can be pointed to Shopify. |
| Sales mode at launch | **Catalog.** No online sales: the company cannot sell online yet. See "Sales modes" below. |
| Sales mode later | **Commerce.** Target: during 2027. Switched on with one setting, with no redesign and no rebuild, except the items in "Designed later" below. |
| EU price rules apply (Omnibus, 30-day lowest price) | yes, from the commerce switch. In catalog mode prices are not shown. Build the components now. |
| Shopify plan | Basic; payments stay off until the switch. |
| Planned apps | **At launch:** native Shopify contact form (requests, *Segnaposto e bomboniere*, corporate gifts); Shopify Email (news and seasonal updates); Google & YouTube (GA4) and Facebook & Instagram (Meta pixel), plus one custom pixel for the request-form Lead event (see Tracking below). **At the commerce switch:** Shopify Shipping (labels, see Shipping below); a product reviews app (chosen and designed at the switch, see "Designed later"). No e-invoicing app and no gift message. |
| Edge-case sizes | Scaled to this catalog: longest total *€ 1.234,56* (4 digits), at most 4 variants per product (the saffron and each oil have 4), plus a very long product name and the length test in the longest language. Replaces the generic 6-digit price in dev/docs/design-spec.md. |
| Out of scope for v1 | Subscriptions, wishlist, loyalty program, B2B portal, blog, pre-orders, review widgets (a Google reviews block may come later), gift message, gift cards, e-invoicing app. Large quantities, chef orders, place cards, favours and corporate gifts go through the request form. Recipes: v1.1 (see Content). Saffron biscuits are in the planned portfolio (see "Branding"): the brand phase plans for them, the v1 storefront doesn't sell them. No field visits. |

---

## Sales modes

The store must work in two modes, controlled by **one global theme setting** (`sales_mode: catalog | commerce`). Every purchase-related component is designed, built and tested in both states now, except the items in "Designed later". On switch day the only work is to flip the setting, turn on payments and shipping, and publish the policies.

The modes apply to every product line: saffron and olive oil.

| Element | Catalog mode (launch) | Commerce mode (2027) |
|---|---|---|
| Price | Hidden. Show *Prezzo su richiesta*. (The current site says *Prezzo non disponibile*: don't keep that wording.) Open: showing the list price in catalog mode depends on the accountant; if yes, catalog mode reuses the commerce price block next to *Richiedi informazioni*, with no new components. | Price, with unit price per gram (saffron) or per litre (oil). Omnibus 30-day lowest price when on sale. |
| Main CTA (product card, product page) | *Richiedi informazioni*. Opens the request form, pre-filled with product and format. | *Aggiungi al carrello* |
| Format selector (saffron 0.25 / 0.5 / 1 / 3 g; oil 0.25 / 0.5 / 1 l bottle, 5 l tin) | Visible. The selected format goes into the request. | Visible. Sets the variant and the price. |
| Cart icon, cart drawer, cart page, checkout | Hidden and unreachable. `/cart` redirects to the request form. | Active |
| Stock / sold-out state | Saffron: not expected, it is always available. Oil: **real**, it can sell out before the next harvest. Show *Esaurito*, with a waiting list for the new oil (through the request form) as the CTA. The new oil arrives every November. | Same, plus a limit of 5 per format in the cart. At the limit: *Ti servono quantità maggiori? Richiedi un preventivo*, linking to the request form. |
| *Segnaposto e bomboniere*, corporate gifts | Request form only | Request form only (custom order, never in the cart) |
| Shipping and returns info on the product page | Hidden | Shown |
| Policies (shipping, returns, terms of sale) | Not published. Privacy and cookie policies only. | Published, linked in the footer and at checkout |
| Product structured data | Product without offer or price | Product with offer, price and availability |
| Reviews | Hidden (no reviews app yet) | Not designed in v1: designed at the switch, with the app (see "Designed later") |
| Customer accounts | Hidden: no account link in the header | Guest checkout allowed; `<shopify-account>` in the header |
| Request form | Main conversion: a *Chi sei?* selector (*Privato*, *Ristorante*, *Negozio*, *Evento*, *Regalo aziendale*), then name, surname, email, phone (optional), message, privacy consent. All requests reach one inbox (the store's sender address; the subject can't be changed): the request type is the first line of the email. Extra fields by type: *Privato*, *Ristorante*, *Negozio* → product, format and quantity (product: saffron, *Olio Serra* or *Olio Ciri*); *Ristorante*, *Negozio*, *Regalo aziendale* → *Ragione sociale* (no invoice fields: see B2B below); *Evento* → event date, number of guests, personalisation wishes; *Regalo aziendale* → delivery date, number of pieces, personalisation wishes. A distinct success state (it is the Lead conversion, see Tracking). One form for the whole site, embedded with the right type preselected where needed. | Stays live for large quantities, restaurants, shops, events and corporate gifts |
| After a request | The farm replies by email within 2 working days and agrees pickup or delivery directly. The success state says so (*Cosa succede ora*); its final wording waits for the accountant. | Same, for requests |

**Regulatory note for the client (not design scope):** a registered farm business can sell its own products online under art. 4 of D.Lgs. 228/2001. Under paragraph 4-bis, it can start as soon as it sends a notice (SCIA) to the town where the farm is based. This may make the switch faster than expected. Check with the accountant, together with three questions: can the list price be shown in catalog mode? Does delivery paid remotely after an email request already count as distance selling (*vendita a distanza*)? Does the oil count as the farm's own product under the same article (own olives, milled by the farm or by a contract mill)? Pickup at the farm is direct farm sale.

---

## Designed later

Items not designed in v1. The commerce switch needs no redesign and no rebuild except for these. Add a row, and a Decision log entry, before leaving anything undesigned.

| Item | Designed when | Why |
|---|---|---|
| Product reviews (Rating Star, Product Rating, Reviews Section; 0-reviews state) | At the commerce switch, with the chosen app | No reviews app until then |
| Recipes (Blog Listing and Blog Article templates) | v1.1 | Recipes are v1.1 content |
| Product Gallery video and 3D states | When video or 3D assets exist | No assets today; v1 galleries are images only |

---

## Brand brief

Describes the company as it should become. What exists today is under "Branding".

- **Who they are:**
  - **Family and history:**
    - Azienda Agricola Iachetta, a family farm in Montesarchio (BN). The land comes from two families, the father's and the mother's, and has been farmed by them for generations: tobacco, sold to processing plants, and olives. Vegetables were grown only for the family's own table: they are not part of the story.
    - The olive groves were planted by the grandfather: *Serra*'s more than 50 years ago (*oltre 50 anni*), *Ciri*'s more than 40 (*oltre 40 anni*). No founding year and no other year is named; never "40 anni di agricoltura".
    - For decades the oil was made for the family's own use. The 2026 harvest is the first bottled, analysed and sold under the farm's name: the oil is new as a product, not as a craft.
    - Saffron since 2020, sold as *Zafferano del Taburno*.
    - **No people:** no family member appears on any touchpoint (website, social, email, labels, price sheet): no faces, names or portraits. Anonymous hands at work are allowed. The family speaks as a collective voice (*noi*, *la nostra famiglia*), and its generations are told through the land.
    - The brand is the farm's: saffron and oil are its lines, and more products may follow.
  - **Place:**
    - Fields at the foot of Monte Taburno, among old olive trees.
    - The Montesarchio castle and tower are on the skyline, and the Taburno ridge is behind.
    - Monte Taburno is part of the Taburno-Camposauro massif. Seen from Benevento, its profile looks like a sleeping woman: locally it is *la Dormiente del Sannio*.
  - **Method, saffron (as stated on their site):**
    - No herbicides, pesticides or chemicals.
    - Flowers hand-picked at dawn, while the petals are still closed.
    - Stigmas separated by hand (*mondatura*) and dried the same day, at a controlled temperature. They are dried, not toasted (*essiccato e non tostato*).
    - Sold only as whole stigmas (*stimmi interi*), never powder.
  - **Method, oil:**
    - Two groves, two oils, each with its own cultivars or blend:
      - ***Olio Serra***: a grove of about 220 trees, planted more than 50 years ago, at about 500 m above sea level, under Monte Taburno. Leccino, Frantoio and Ortice (a Sannio cultivar), with a few Melella and Racioppella trees. Picked in early November.
      - ***Olio Ciri***: small groves, about 110 trees, planted more than 40 years ago, in the Cirignano hamlet. A blend of Leccino and Frantoio. Picked in early October.
    - Picked with hand-held shakers (*abbacchiatori*).
    - Milled the same day at an outside mill, Olearia Russo in Montesarchio. Cold extracted.
    - Stored in stainless-steel tanks.
    - The olive trees are treated: the saffron's "no chemicals" claim doesn't extend to the oil (the treatments are not communicated).
    - No farm figures (kg of olives per litre, hours from tree to mill): use general figures, written as approximate, or none.
  - **Proof of quality:**
    - Saffron: lab-tested with UNIMONT protocols (University of Milan); the analysis is repeated every harvest. Site wording: *analizzato secondo i protocolli UNIMONT (Università di Milano)*, not "tested by UNIMONT" unless UNIMONT's own lab runs it. Results put the saffron in ISO 3632 *Categoria I*, the top grade.
    - Oil: chemical analysis of the 2026 harvest. Both oils are well inside the extra virgin limits (acidity ≤ 0.8, peroxides ≤ 20, K232 ≤ 2.50, K268 ≤ 0.22, ΔK ≤ 0.01); *Serra* is the cleaner of the two, which backs its higher price.

      | 2026 harvest | Acidity (%) | Peroxides (meq O₂/kg) | K232 | K268 | ΔK |
      |---|---|---|---|---|---|
      | *Serra* | 0.11 | 4.3 | 0.96 | 0.12 | 0.002 |
      | *Ciri* | 0.12 | 8.6 | 1.78 | 0.13 | 0.001 |

      - Done by a lab in Benevento, not named on the site. No panel test and no polyphenols yet. These can't be borrowed from other producers: the panel test is what makes the oil legally *extravergine*, and a polyphenol claim needs the farm's own value. Until then: no polyphenol claim.
      - Whether the values appear on the site is a brand step 1 decision (see "Branding", positioning hint): the saffron's values never do.
    - They say chefs choose the saffron. Not used as a claim on the site (no names can back it): chefs are addressed directly on *Per ristoranti e negozi*.
  - **What makes them different:**
    - Lab-tested quality (a lab grade, not just "artisanal" claims), for the saffron today.
    - A specific, photogenic place.
    - A real farming family, told as a collective voice and through the land's history, never through individuals (see "No people").
    - Very small, traceable production.
- **Product category and price range:**
  - Product types:
    - *Zafferano in stimmi* in small glass jars. The 1 g jar is the saffron's hero product. The 3 g jar is the large format for restaurants and frequent cooks.
    - *Olio extravergine di oliva* (the chemical analysis fits the category; the panel test, still to do, confirms it), in two oils: ***Olio Serra*** and ***Olio Ciri***. Both come in a 0.25 l, 0.5 l and 1 l bottle and a 5 l stainless-steel tin. The names are the bottle names: each oil comes from its own grove, so cultivars and blend differ too (see Method, oil). **Hero product:** *Olio Serra* 1 l. Tasting: both fruity and pungent; *Ciri* is more bitter.
    - *Segnaposto e bomboniere* for ceremonies (weddings, christenings, communions): saffron place cards and favours (saffron in small vials, with a tag that also works as a place card). A custom order, always through the request form. ("Bomboniere" is the word people search for.) Saffron only: no oil favours.
    - Corporate gifts (*regali aziendali*), mainly at Christmas: on request, through the same form. A saffron and oil gift box is planned.
    - For ceremonies and corporate gifts: no product page with prices or options. The price is quoted by quantity.
    - Corporate gifts get a short *Regali aziendali* page in v1, same template as *Segnaposto e bomboniere*, with the form preselected on *Regalo aziendale*.
  - Price range, saffron:
    - Current prices: 0.25 g €8 (€32/g), 0.5 g €12 (€24/g), 1 g €24 (€24/g).
    - New prices (1 g capped at €26): 0.25 g **€8** (€32/g), 0.5 g **€14** (€28/g), 1 g **€26** (€26/g), 3 g **€72** (€24/g).
      - The price per gram falls as the jar grows, so the 1 g jar becomes the logical choice.
      - All four stay inside the market range for Italian stigmas and below the certified Category I producers checked (e.g. €45/g list price for 0.5 g).
    - Market reference: Italian saffron in whole stigmas retails at about €22–39/g (benchmarks from October 2026).
    - **Positioning: certified quality at an accessible price.** The 1 g jar is just below the closest competitor (Zafferano del Matese, €28), and the 3 g jar is below its €75 3 g jar. Both are well below organic certified producers (around €44/g).
  - Price range, oil (proposed; *Serra* about €18/l is the client's figure, the rest is scaled from it):

    | Format | *Olio Serra* | *Olio Ciri* |
    |---|---|---|
    | 0.25 l bottle | €7 (€28/l) | €6 (€24/l) |
    | 0.5 l bottle | €11 (€22/l) | €10 (€20/l) |
    | **1 l bottle** | **€18 (€18/l)** | €16 (€16/l) |
    | 5 l tin | €75 (€15/l) | €70 (€14/l) |

    - Same logic as the saffron: the price per litre falls as the format grows. *Serra* costs slightly more (altitude, the hero).
    - The tin is the same oil as the bottles, with its name on it: it is for everyone (consumers and trade), only a larger, cheaper-per-litre format.
    - Market reference (December 2026, thin data, check at brand step 1): Sannio producers sell 5 l tins at about €52–70 (about €10–14/l); one Sannio organic monocultivar sells at €14.90 for 0.5 l (€29.80/l). Some producers sell a generic "extra virgin" in the tin and keep their named monocultivars for bottles: here both named oils come in the tin, which sets them apart.
    - **Positioning:** like the saffron, quality at an accessible price: the tins sit above the local tins, the bottles below the premium organic monocultivars.
  - *Segnaposto e bomboniere* and corporate gifts: priced by quantity, on request. Contact form only.
- **Catalog size:**
  - **Saffron: 1 product with 4 variants** (decided; the current site has 3 separate products and no 3 g).
    - One page carries all the shared content: story, quality grade, how to use, and reviews in commerce mode.
    - The price per gram can be compared at a glance.
    - The format choice goes straight into the request form.
    - Each variant has its own photo (the 3 g uses the 1 g photo for now) and its own URL (`?variant=`).
  - **Oil: 2 products with 4 variants each**, as for the saffron: *Olio Serra* and *Olio Ciri*, each with its own page (story, tasting notes, pairings) and the four formats as variants, each with its own photo and URL (`?variant=`).
  - ***Segnaposto e bomboniere*:** a separate page with the request form embedded, *Evento* preselected; never a product with a price.
  - Collections: *Zafferano*, *Olio*. The *Zafferano* page shows one card per format (four cards, each linking to `?variant=`), so the formats can be compared at once. The *Olio* page shows the two oils side by side; one card per oil or one per format (eight cards) is decided in design. *Idee regalo* is a content page (v1.1, see Content), not a collection, unless gift boxes are added later. *Ricette* is content, not a collection.
  - Variant types: saffron weight: 0.25 g, 0.5 g, 1 g, 3 g; oil format: 0.25 l bottle, 0.5 l bottle, 1 l bottle, 5 l stainless-steel tin (the same for both oils).
  - Larger quantities on request (the current site has a note pointing to the form).
  - Special cases:
    - **Saffron: always available.** The product is always on sale; there are no pre-orders.
      - Internal only, never shown on the storefront: the crocus flowers in October–November, and the new harvest goes on sale in March/April of the following year, after resting and after the lab analysis.
      - Saffron stored in the dark keeps its Category I grade for 24 months, so stock can cover the whole year.
    - **Oil: seasonal.** Olives are picked in autumn, the new oil (*olio nuovo*) is the high point, and stock can run out before the next harvest. Fresh oil is a selling point.
    - **Harvest year.** The saffron shows no harvest year on the storefront: not on product pages, cards, emails or structured data. (The lot number and best-before date stay on the physical label, as the law requires.) The oil may be the opposite: the harvest year is a reason to buy, and Italian labelling rules may require it on the label (see legal below). Decide per line at brand step 1.
    - **Christmas is the gifting peak.**
    - **Ceremony season:** May–September.
  - Product information the product page must carry:
    - **Saffron:**
      - **Net weight and servings.**
        - Rule: **0.04 g per portion** (about 80–100 g of rice).
        - Result: 0.25 g → *fino a 6 porzioni*, 0.5 g → *fino a 12 porzioni*, 1 g → *fino a 25 porzioni*, 3 g → *fino a 75 porzioni*.
        - Still a cautious figure: competitors claim 25–40 portions per gram.
        - Use the same rule everywhere: product page, cards, labels, recipes.
      - **Flowers in the jar** (from about 150 flowers per gram): 0.25 g → *circa 40 fiori*, 0.5 g → *circa 75 fiori*, 1 g → *circa 150 fiori*, 3 g → *circa 450 fiori*, all picked by hand.
      - **Quality grade.** ISO 3632 Category I, tested with UNIMONT protocols (University of Milan). No analysis values and no certificate anywhere on the site.
      - **Origin.** Montesarchio (BN), foot of Monte Taburno.
      - **Tasting notes.** Bitter, earthy notes with rose and honey; a bright dark-red colour. Works in sweet, savoury and spicy dishes.
      - **How to use** (already written on the current site; a good numbered component):
        1. Optional: warm the stigmas on baking paper on a hot surface.
        2. Steep them in very hot water for at least 1 hour, covered.
        3. Add everything, stigmas included, near the end of cooking.
      - **Storage and shelf life:** best before date (*TMC*) and lot number, on the label. Keep the jar closed, away from light and humidity.
      - **Allergens.**
        - Saffron is not one of the 14 allergens in Annex II of EU Reg. 1169/2011.
        - Show Allergeni: nessuno.
      - **Nutrition table.** Not mandatory for spices under EU Reg. 1169/2011, Annex V.
    - **Oil** (for each of *Serra* and *Ciri*): what sets it apart from the other oil, category, volume, origin, cultivars, harvest period, milling, tasting notes (fruitiness, bitterness, pungency), pairings, storage, nutrition table (mandatory for oil; it may use generally established values for olive oil instead of the farm's own analysis, EU Reg. 1169/2011 art. 31(4); the labelling advisor confirms), plus the analysis (see Proof of quality).
- **Target audience:**
  - **Primary:**
    - Italian home cooks, 35–65, who care where their food comes from.
    - Ready to trade up from supermarket sachets and supermarket oil.
    - They buy saffron for risotto, pasta and holiday baking; oil every few weeks, so the oil brings them back more often than the saffron.
  - **Primary (professional):**
    - Chefs and restaurants (they say chefs choose the saffron).
    - **Never name clients:** no restaurants, shops or fairs supplied are named anywhere on the site.
    - They want larger quantities and repeat orders, through the request form (*Ristorante* in the selector). The 5 l tin suits them, as it suits families who use a lot of oil.
    - A short *Per ristoranti e negozi* page explains the offer for restaurants and shops (resellers).
  - **Secondary:**
    - Gift buyers, especially at Christmas.
    - Couples and families planning ceremonies (*segnaposto e bomboniere*).
    - Companies buying Christmas gifts.
    - Locals and visitors to the Sannio.
  - Traffic sources and devices: likely mostly mobile, from Instagram and Facebook (both linked in the footer), word of mouth and local events.
  - **Tracking:** GA4 through the Google & YouTube app, Meta pixel through the Facebook & Instagram app, and one custom pixel that sends a Lead event on request-form submission (`form_submitted`), with Marketing and Analytics consent required. Shopify's native cookie banner stays; its texts name analytics and marketing cookies. Launch gate: in the preview, after *Rifiuta*, nothing is sent; if the Google app still fires, GA4 moves to a custom pixel with Google Consent Mode set by hand.
- **Brand personality** (the farm's, for every line): rooted, genuine, warm, precise, unhurried. A starting point: brand step 1 may sharpen or revise it, and logs any change.
- **Reference brands:** none.
- **What to avoid:**
  - Saffron category clichés:
    - leaning heavily on *oro rosso* (the current site uses it in its main line);
    - gold foil, faux-luxury black-and-gold;
    - "exotic" Middle-Eastern motifs;
    - stock risotto shots.
  - Oil category clichés (confirmed by the client): *oro verde*, the twin of *oro rosso*; olive branches and amphorae as decoration; faux-antique rustic labels; bread-dipping stock shots. Real olive trees in photography are fine: the place is the point.
  - Generic Italian clichés: tricolore flags, checked tablecloths, burlap-and-twine kitsch.
    - The tricolore ribbon stays on the physical saffron jar for registration/licence reasons. It is not a motif for the brand, the website or the design system.
  - Generic copy that could belong to any producer: *opera d'arte culinaria*, *sapore ineguagliabile*, *un tocco di magia*. Replace it with concrete facts: place, dawn harvest, same-day drying, lab grade, time from olive to mill.
  - Confusion with **Zafferano**, the Italian tableware and lighting design brand, wherever the saffron line keeps that name: "del Taburno" must always be present and legible. In the current logo it is tiny and nearly unreadable.
  - Health or medicinal claims (see legal below).
  - Looking like the rest of the category: almost every saffron site uses the same purple flowers, baskets and fields, in the same way; almost every oil site uses the same olive branches and golden pours.
- **Terminology:**
  - *Stimmi* is the main term in names, headings and labels (*Zafferano in stimmi*).
  - *Pistilli* stays in descriptions and SEO (titles, meta, alt text), because it is the word people search for.
  - Oil: the category name on the label is regulated (*olio extravergine di oliva*): use it exactly; other oil terms are checked with the labelling advisor (see legal below).
- **Existing assets** (logo, palette, typefaces and layout motifs: see "Branding", "Current brand"; the brand phase replaces them):
  - **Source files:** the assets are in `dev/resources/`:
    - `media/foto/old/`: original photos from the current site;
    - `media/foto/new/`: new photos;
    - `media/logo/`: `logo.svg` and the circular stamp versions;
    - `media/vasetti/`: front shots of the 0.25 g, 0.5 g and 1 g jars, plus a top view.
    - No screenshots of the current site are kept: brand step 1 audits the current brand from the live `zafferanodeltaburno.it` and the logo files.
  - **Photography** (own, mostly smartphone, natural light; usable with editing):
    - **Direction:** hero images show the place (the castle, olive trees, the Taburno ridge at dawn), which no competitor has. The olive trees already appear in the saffron photos: they become a subject of their own. Flowers and baskets are supporting images, not the opening ones.
    - **Strong:**
      - fields at dawn with olive trees and the Montesarchio castle;
      - crocus close-ups, including a bumblebee on a flower;
      - wicker baskets full of picked flowers;
      - a crocus on linen;
      - stigmas heaped on stone;
      - an opened jar spilling stigmas on a light surface;
      - risotto on a black background.
    - **Needed:**
      - scale shots (jar in hand);
      - hands at harvest (saffron and olives): anonymous hands only, no faces (see "No people");
      - the drying step;
      - the olive harvest and the mill;
      - oil product shots: both oils, all four formats;
      - gift packaging, *segnaposto e bomboniere*.
    - Design doesn't wait for them: existing photos, plus placeholders at the real aspect ratios for missing shots. The Imagery artboard carries a shot list (subject, ratio, light, crop) for the client's photographer.
    - Originals: in `dev/resources/media/foto/`.
    - **Product photos:** the jar shots in `dev/resources/media/vasetti/` (front of the 0.25 g, 0.5 g and 1 g jars, plus a top view) are the official saffron photos until the rebrand changes the labels: then the jars are shot again. The 3 g variant uses the 1 g photo (`vasetto-1-fronte.jpg`) for now. They are on a wood-effect background, not on a neutral or cut-out one.
  - **Packaging today:**
    - Small hexagonal glass jar with a gold lid.
    - Tricolore ribbon.
    - Crimson card tag with the crocus mark.
    - Printed label (legal info, lot, TMC).
    - **To add:** a QR code on the card tag, linking to the *Come si usa* page.
    - Oil: 0.25 l, 0.5 l and 1 l glass bottles with an adhesive label; a 5 l stainless-steel tin, screen-printed, with an adhesive label too. Same for both oils. Bottle, placeholder until the real one is chosen: tall, square, dark-green glass (*marasca* type), with an aluminium screw cap and a non-refillable pourer (*tappo antirabbocco*, which Italy requires for oil served in restaurants: to confirm). Suppliers to choose; see "Branding", "Identity constraints".
  - **Content:**
    - No recipes or blog posts exist; the old menu items were empty.
    - v1:
      - the how-to-use guide on the saffron product page;
      - a short *Chi siamo* page, about the farm and the family, told as a collective, with no individuals (see "No people");
      - a ***Dal fiore al vasetto* page**: the saffron's year in the field told as a calendar (corms in the ground, flowering, dawn harvest, *mondatura*, drying), with no year named.
        - Use numbers, which explain the price better than adjectives. Reference figures, always written as approximate (*circa*):
          - **about 150 flowers per gram**, i.e. about 450 stigmas (the figure in UNIMONT's good-practice guide; other sources give 120–200);
          - **about 30 minutes of hand work per gram**, picking and *mondatura* together (common estimate: about 500 hours per kg);
          - **about 3–4 weeks of harvest**, between late October and November; each flower wilts within a day or two, so it is picked at dawn, every day.
        - These are general figures, not the farm's own measurements. If the farm's own figures differ, use those instead.
      - the same for the oil, from olive to bottle: the two groves, the harvest with *abbacchiatori*, same-day milling, cold extraction, steel tanks (no farm figures: general ones, written as approximate, or none);
      - a ***Il territorio* page**:
        - *la Dormiente del Sannio*, the Montesarchio castle, the olive trees;
        - pairings with the local wines (Aglianico del Taburno, Falanghina), reused later in the recipes.
      - a ***Qualità* page**: for the saffron, what ISO 3632 measures (colour, aroma and bitterness, i.e. crocin, safranal and picrocrocin), what Category I means, and that the saffron is tested with UNIMONT protocols (University of Milan); for the oil, what its analysis measures, if there is one. No analysis values and no certificate;
      - a short **FAQ** (5–6 questions): stimmi or powder, how much to use, storage, why it costs so much; for the oil: Serra or Ciri, how to store it, what the analysis means, why the tin.
        - The longest answer is **how to recognise real saffron**: powders can be cut with turmeric, calendula, beetroot or colourings, while whole stigmas cannot be faked so easily.
      - a ***Come si usa* page**, reached from the QR code on the jar tag (see Packaging): the three steps and the doses for each format. It is written for people who received the jar as a gift.
      - **captions on the gallery** (the current *Qualche scatto rubato alla natura*): one line per photo saying where, when and what it shows;
      - a *Per ristoranti e negozi* page;
      - a *Segnaposto e bomboniere* page;
      - a *Regali aziendali* page.
    - **Navigation** (to revise after the brand phase: it has no place for the oil yet):
      - main menu: *Zafferano* (collection) · *La nostra storia* (*Dal fiore al vasetto*, *Qualità*, *Il territorio*, *Chi siamo*) · *Regali* (*Segnaposto e bomboniere*, *Regali aziendali*) · *Per ristoranti e negozi* · *Contatti*;
      - footer: also *FAQ*, *Come si usa* and the legal pages;
      - contact always in the header and the footer.
    - v1.1:
      - **recipes by course** (*antipasti*, *primi*, *secondi*, *dolci*), well beyond risotto, each with a Sannio wine pairing, using saffron, oil or both.
      - a ***Idee regalo* page** for occasions (Christmas, ceremonies, corporate gifts), leading to the request form with the right type preselected.
  - **Platform:**
    - The current site is WordPress, not accessible. Nothing can be exported.
    - Content is rewritten from the screenshots.
    - Set up Shopify redirects for the known old URLs, e.g. `/prodotto/zafferano-in-pistilli-da-025-grammi/` and `/prodotto/zafferano-in-pistilli-da-1-grammo/`. Each one goes to the product with the matching variant. With a new domain, `zafferanodeltaburno.it` redirects too (see Domains).
  - **Contacts:**
    - Today: info@zafferanodeltaburno.it. With a new company domain, the address moves to it (after the naming), and the old one forwards.
    - Retire the Gmail address from the site.
- **Shipping and legal specifics:**
  - **Online sales permission.** None today; see "Sales modes".
  - **Food labelling.**
    - Labels must meet EU Reg. 1169/2011: name, net quantity, best-before date, lot, name and address of the food business operator, origin.
    - **Labelling advisor** (to choose before brand step 6): whoever checks the labels against the law, e.g. the farmers' association the farm belongs to, a food technologist, or the Camera di Commercio labelling desk. Not the accountant.
    - Oil also follows the olive oil marketing standards, Delegated Reg. (EU) 2022/2104 (category name, origin, storage, optional indications such as harvest year and tasting terms), as amended. The labelling advisor confirms the oil label before brand step 6, including whether Italy requires the harvest year.
    - In commerce mode the product page must show the mandatory information before purchase.
  - **Claims.**
    - Remove the medicinal claim on the current product page (*proprietà … medicinali*). Health claims not authorised under EU Reg. 1924/2006 are not allowed: the oil polyphenol claim is allowed only under its exact conditions (labelling advisor).
    - *Senza prodotti chimici / metodi naturali* is fine for the saffron only. No company-level claim, tagline or value implies natural, chemical-free or organic farming: the olive trees are treated. Don't say *biologico* / organic without certification.
    - Show *Categoria I* only while it is backed by a current analysis. The analysis is kept on file, not published.
  - **Privacy.** The request form needs the GDPR consent checkbox (already present) and a link to the privacy policy.
  - **Shipping** (commerce mode):
    - Italy only.
    - Saffron: small, light, non-perishable parcels.
    - Oil: heavier and liquid, in glass bottles (0.25 / 0.5 / 1 l) or the 5 l steel tin (about 5 kg with the oil). Every format ships or can be picked up at the farm, the tin included. Up to 6 bottles per parcel.
    - **Carrier: Poste Italiane through Shopify Shipping.**
      - Labels are made inside Shopify, at Shopify's pre-negotiated rates, with no extra app and no contract.
      - Parcels can be dropped at any post office near Montesarchio.
      - Check that the carrier's rules and weight bands suit oil in glass.
    - **Packing:** the jar is glass. Use a small, padded, branded box, sized to fit one to three jars. Oil: a cardboard shipping box made for bottles, up to 6; branding it is part of the brand deliverables.
    - **Free-shipping threshold:** €30 (e.g. a 1 g jar plus a 0.25 g jar). Competitors set it between €15 and €30. To review with the oil: heavier parcels cost more to ship.
  - **B2B.** Italian business customers need e-invoices through SDI:
    - online checkout is for consumers only, with Shopify's native *Codice Fiscale* and *PEC* fields;
    - every business order (restaurants, shops, corporate gifts) goes through the request form;
    - invoice data (P.IVA, SDI code or PEC) is collected by email when the quote is confirmed, not on the form;
    - no e-invoicing app: invoicing stays with the accountant.
  - No age checks, restricted destinations or hazardous goods.

---

## Branding

A rebranding: the farm sold one product under a product name, *Zafferano del Taburno*, and now becomes a farm brand with olive oil and, later, more products. The brand is the farm's: the storefront is one of its touchpoints.

- **The company:**
  - Azienda Agricola Iachetta, Montesarchio (BN), Italy: a family farm on land farmed by two families for generations (tobacco, olives). Olive groves over 50 years old (*Serra*) and over 40 (*Ciri*); oil made for the family until the 2026 harvest, the first sold under the farm's name. Saffron since 2020. See "Family and history".
  - **Why now:** the olive oil goes on sale (each season: *Ciri* from early November, *Serra* from late November), and *Zafferano del Taburno* can't carry it. The website and the labels are being redone anyway.
  - Certifications: none, and none planned (no organic, no PDO).
  - **Timeline:** the brand is frozen (v1.0) by the end of February 2027. The first new labels are the saffron jars of the harvest that goes on sale in March/April 2027; the oil labels change from the 2027 harvest (October 2027). The 2026 oil sells out with the labels it has. The storefront launches only with the new brand, never before.
- **Business goals:**
  - launch the olive oil (2026 harvest);
  - start online sales in 2027 (the commerce switch);
  - grow trade customers: restaurants and shops, for saffron and oil;
  - saffron biscuits later, with a pastry partner. No field visits.
- **Portfolio:**
  - **Current:** saffron in whole stigmas (4 formats); *segnaposto e bomboniere*; corporate gifts. Consumers and trade.
  - **Planned:**
    - extra virgin olive oil: *Olio Serra* and *Olio Ciri*, each in 0.25 / 0.5 / 1 l bottles and a 5 l tin; on sale each November; every format for consumers and trade;
    - saffron biscuits (like *cantucci*), made with a pastry workshop as partner; end of 2027. A line of the farm brand, co-branded with the partner (not chosen yet), which appears on the label as producer (food business operator). The farm's saffron is the proof.
    - a saffron and oil gift box.
  - **Stretch** (what the company name and the architecture must fit): food from the farm's own crops; products made from them with partners (biscuits; possibly liqueur and honey); non-food products (e.g. cosmetics) are not ruled out. Excluded: hosting visitors (tours, field visits).
  - Activities: *segnaposto e bomboniere* (saffron in small vials) and corporate gifts are services on request, with no names of their own.
- **Touchpoints:** saffron jar label and card tag; favour vial tag (*segnaposto e bomboniere*); oil bottle and tin labels; shipping box; storefront; Instagram and Facebook; email; farm signage; local events and markets; restaurants and shops that resell; the *Per ristoranti e negozi* price sheet; stationery; workwear; gift box.
- **Current brand:** *Zafferano del Taburno*, the saffron's brand, also used as the farm's public name (site, social, domain, email). No brand for the farm itself.
  - **Logo:**
    - Lilac crocus with three red stigmas, next to "Zafferano" in a red handwritten script, with "DEL TABURNO" in very small caps.
    - There is also a circular badge version: the crocus inside the ring text "ZAFFERANO DEL TABURNO".
    - Where it appears: jar label, card tag, site header, social avatars.
    - Source files: `dev/resources/media/logo/`.
  - **Palette** (sampled by eye from screenshots, approximate):
    - cream / butter yellow, header band: ~#FDEFC9
    - crimson / wine red, headings and buttons: ~#A62B3A
    - lilac, crocus mark: ~#B9A0D4
    - pale lavender, footer: ~#E8EAF5
    - lavender-grey, bottom bar: ~#BCC1D8
    - The three saffron colours (crocus violet, stigma red, saffron yellow) come from the product. They fit the saffron line; whether they fit the farm brand is a brand step 4 question.
  - **Typefaces:**
    - Headings: a bold brush script.
    - Body: a neutral grotesque (Inter or similar).
    - The script is used for every heading and becomes heavy and hard to read in long titles.
  - **Layout motifs:** wavy section dividers; blob-shaped image masks; centred split navigation around the logo. (The menu also has a broken placeholder item, *emptyo*.)
  - **Voice:** generic and lyrical (*oro rosso*, *opera d'arte culinaria*), with a medicinal claim to remove (see legal).
  - **Must stay:**
    - the crocus mark, at least for the saffron line (whether it also marks the farm is decided at brand step 1): its idea, a crocus with three red stigmas, still recognisable but redrawn. Not the current drawing, not lilac as a protected colour (colour is a brand step 4 decision). The circular badge is optional: it may come back if a direction needs it;
    - the recognition of *Zafferano del Taburno* by current customers: the name survives at least as the saffron line, or as an endorsement during the transition (brand step 1). It is **not a registered trademark**, and the customer base is modest and mostly local: an endorsement on the jar for one or two seasons, with the farm brand clearly present, is enough. It gets the same preliminary checks as *Serra* and *Ciri* at brand step 2, plus the "Taburno" flag (see Naming constraints);
    - the equity of `zafferanodeltaburno.it` and of the social profiles (redirects, renamed handles, not new empty accounts);
    - the facts-first story: place, dawn harvest, lab grade.
  - **Must go:** the brush-script headings and the red script "Zafferano" wordmark; *oro rosso* and the lyrical copy; the wavy dividers, blob masks and the cream band; "DEL TABURNO" too small to read.
- **Positioning hint for brand step 1: proof, not adjectives.** The strongest differentiator is a lab grade, so the proof becomes the brand. Figures explain the price: about 150 flowers and about 30 minutes of hand work per gram, 3–4 weeks of harvest. Brand step 1 checks whether it holds for the whole farm: it does only if the oil has its own proof (analysis, time from olive to mill, cultivars). It already has: a named grove for each oil, *Serra*'s altitude (about 500 m, under Monte Taburno), a Sannio cultivar (Ortice), same-day milling, and a chemical analysis well inside the extra virgin limits. Open: publishing the oil's values (they change every harvest, so they tie the page to the harvest year). Risk: clinical for gift buyers and ceremonies.
- **Competitors** (use them to differ from, not to copy):
  - **Saffron** (sites analysed in December 2026):
    - **Closest competitor:** Zafferano del Matese, Sassinoro (BN), https://zafferanodelmatese.com
      - Same province.
      - Claims Category I, hand harvest at dawn and a national park, without saying who tested it or what the grade means.
      - Prices: 0.25 g €8, 0.5 g €15, 1 g €28, 3 g €75.
      - Shopify shop, bomboniere on request, field visits, reseller page, recipes, IT/EN, free shipping from €29.99.
      - How we differ: we name the lab (UNIMONT) and explain what Category I means (see the *Qualità* page), use a more specific place (castle, olive trees, Taburno ridge), and have a lower price.
    - **Azienda Agricola Monaco**, Cilento, https://www.aziendamonaco.it
      - Stigmas at about €30/g (0.5 g and 1 g), plus liqueur and cosmetics.
      - Gives numbers on the process (about 200 flowers per gram, about 20 days of harvest).
      - A few customer reviews; no certification shown.
      - A farm with several lines, like ours will be: study how it presents them.
    - **Zafferano Montesano**, Vallo di Diano, https://zafferanomontesano.sumupstore.com
      - SumUp store.
      - A 0.1 g sachet at €4.50, plus many derived products (biscuits, liqueur, beer, honey, soap).
      - Almost no content.
    - **Zafferano di Castell'Arquato**, Emilia, https://zafferanocastellarquato.it
      - Organic.
      - Prices: 1 g €44, 0.5 g €28, 0.2 g €13.50.
      - A dedicated ISO 3632 page and a "Zafferano 360°" section (history, plant, cultivation). The best example of proving quality.
    - **Zafferano del Cardinale**, Lombardy, https://www.zafferanodelcardinale.com
      - No cart: sales by contact form, email or phone, as in our catalog mode.
      - Dosing and menu advice for restaurants, with a *Ristorante* option in the contact form.
      - A short FAQ and a gallery with captions.
    - **Zafferia**, https://zafferia.com/it
      - Iranian saffron at low prices (1 g €12.90).
      - Shopify shop, testimonials, recipes blog.
      - Free shipping over €20. Luxury tone.
    - **Zafferano Collina d'Oro**, Como, https://www.zafferanoacomo.com
      - Shop with recipes, *Lo sapevi che…* facts and a press page.
      - Also sells corms and saffron-field design.
    - **Coop. Altopiano di Navelli** (Zafferano dell'Aquila DOP), https://www.zafferanoaltopianonavelli.it
      - DOP with a strict specification.
      - Jars of 0.5 g and 1 g, and powder in sachets.
      - Lists its points of sale and offers visits.
    - **Zaffy**, https://zaffy.it
      - Industrial brand, mostly powder and saffron snacks.
      - Recipes by course, a downloadable recipe book, tasting notes.
      - Free shipping over €15.
    - **Zafferù**, Carrù (CN), https://www.zafferu.com
      - Prices: 1 g €22, 0.5 g €12; servings stated per format (1 g → 35–40).
      - Guides, FAQ and a price explainer.
      - Bomboniere and corporate gifts; Google reviews shown.
    - Not analysed (the sites did not load): Zafferano Emiliano (https://www.zafferanoemiliano.com), Saglietti 1941 (https://www.saglietti1941.it).
    - Not a competitor: **Associazione Zafferano Italiano**, https://www.zafferanoitaliano.it
      - A non-profit association of producers.
      - It has a registered territorial trademark, a production specification and a control system.
  - **Olive oil:** researched at brand step 1: small producers in the Sannio and the Valle Caudina first, then Campania; also family farms that sell several products (oil, wine, preserves) under one name.
- **Naming constraints** (the company name; line names if the architecture needs them):
  - **Shape:** a single word, no spaces (a hard rule).
  - **Name types:** Latin leads: at least 2 of the 3–4 territories are Latin (Latin words, compounds, Latin roots; e.g. the land and the work, light and dawn, the place in its Latin forms). Prefer rare Latin words, compounds and coinages on Latin roots over dictionary-common ones (*Terra*, *Aurora*, *Lux*, *Ager*…), which are often registered in food classes and weak as marks: a common word reaches the shortlist only if the class 29/30 checks come back clean. The other territories still give single words: place (Taburno, Montesarchio, *la Dormiente*, Valle Caudina, and Latin forms such as *Caudium*, *Taburnus*), dialect root, evocative Italian, invented with a Latin feel.
  - **Excluded:** the family name (*Iachetta*), on its own or in a compound; names with "zafferano" or "olio" in them (the company outgrows both); food-only words (taste, kitchen), since non-food lines are possible.
  - **Portfolio:** the name must fit saffron, oil and biscuits made with a partner (co-branded), and the stretch in "Portfolio" above (liqueur, honey, non-food).
  - **Product names already chosen:** the oils are *Serra* and *Ciri*. Brand step 2 doesn't rename them, but runs the same preliminary checks on them (trademarks in class 29, other oils with the same name), and the company name must sit well next to them (e.g. "<company> · Olio Serra").
  - **Languages:** Italian and English; easy to say and spell for English speakers.
  - **Place names and protected designations:** "Taburno" is in the protected wine name *Aglianico del Taburno* (DOCG), and the Sannio has protected designations for wine and possibly for oil (sources disagree on whether the *Sannio Caudino Telesino* oil is a PDO and on its area). A place name can still work, but brand step 2 flags it for the trademark lawyer. Latin place names are allowed under the same flag (*Caudium*: "Caudino" is in the *Sannio Caudino Telesino* oil name); none enters the top 3 without its flag visible.
  - **Domains:** `.it` free is required; `.com` is a strong plus, not a kill criterion.
  - **Trademark classes** (to confirm with the lawyer): 29 (olive oil), 30 (saffron, biscuits, honey); 35 if trade sales need it. **Filing:** Italian (UIBM), classes 29 and 30, before any new label is printed; other classes when a product exists. **Naming checks** conflicts in classes 3 (cosmetics), 29, 30 and 33 (liqueur): a conflict in any of them removes the name. Class 31 (corms, plants) is not checked. No lawyer chosen yet.
  - **Territories:** Italy; no export planned. An EU filing only if the lawyer advises it.
  - **Social:** Instagram and Facebook; the current *Zafferano del Taburno* handles are renamed or kept for the line (brand step 1). A handle may take a suffix (e.g. `<name>.farm`, `<name>_sannio`) if the exact one is taken.
- **Identity constraints:**
  - **Smallest application:** the tag on the favour vials (*segnaposto e bomboniere*), smaller than the 0.25 g jar label. Dimensions not measured yet: brand step 4 uses placeholders and marks them as such.
  - **Saffron jars:** the hexagonal glass jar stays (0.25, 0.5 and 1 g: one shape, three sizes); the 3 g uses a larger four-sided (square) jar, so the label system covers two jar shapes. The lid colour changes only if the supplier offers alternatives. The card tag stays as a format, carries the QR code to *Come si usa*, and takes the new identity's colours. Jar dimensions: placeholders until measured.
  - **Other applications:** saffron jar label and card tag (with QR), oil labels for two oils on three bottle sizes (0.25 / 0.5 / 1 l) and on the 5 l stainless-steel tin. Bottles: glass with an adhesive label. Tin: screen print on the steel plus an adhesive label (assumed: the screen print is shared by both oils, the label says which oil and carries the legal information). Bottle: tall, dark-green glass (placeholder model: see Packaging today; labels from a local digital printer, to choose). Also: shipping box, farm sign, social avatars, storefront header, favicon.
  - **Print techniques:** not decided yet. The identity must work in digital print and in one colour; the tin is screen-printed.
  - **Typeface budget:** free fonts preferred; a paid licence only if inexpensive.
  - The tricolore ribbon stays on the saffron jar; it is not part of the identity.
- **Deliverables in scope:** logo system (farm logo, saffron and oil lockups); saffron jar label (hexagonal and square jars) and card tag; favour vial tag, also usable as a place card; label system for the two oils (*Serra* and *Ciri* told apart at a glance, same family) on the three bottles and the 5 l tin; shipping box; *Per ristoranti e negozi* price sheet; social templates; email header; market stall banner; farm sign; stationery; workwear; the saffron and oil gift box. Out of scope: reseller shelf material, vehicle livery.
  - **Mandatory label information:** saffron, EU Reg. 1169/2011 (see legal); oil, EU Reg. 1169/2011 plus Delegated Reg. (EU) 2022/2104. The producer and the labelling advisor check the final labels.
- **Approval:** the family's son, who runs the project, signs off strategy, names and identity. The parents see the top 3 names and the chosen identity direction before the final sign-off.

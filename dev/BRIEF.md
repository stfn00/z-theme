# BRIEF.md — Project brief

The only file filled in per client. Every other file in the kit refers to the values here: never copy them into prompts, rules or code.

The more precise this brief is, the less generic the design will be. Write in English; quote storefront copy in its own language.

---

## Project values

| Key | Value |
|---|---|
| Brand name | Zafferano del Taburno |
| Legal entity | Azienda Agricola Iachetta, Via Fontana 14, Montesarchio (BN). P.IVA 01631550629. Shown in the footer as today. |
| Canvas title | `Zafferano del Taburno - Design System` |
| Storefront languages | default: Italian (it); others: English (en) |
| Longest language (length tests) | Italian |
| Markets | Italy (primary) |
| Currencies | EUR |
| Domains | One domain: `zafferanodeltaburno.it` (live). Add English as a subfolder (`/en/`). `.it` is an EU country-code domain, so check P2 in dev/docs/platform.md. The old WordPress is not accessible, but the client can log in to the domain registrar, so DNS can be pointed to Shopify. |
| Sales mode at launch | **Catalog.** No online sales: the company cannot sell online yet. See "Sales modes" below. |
| Sales mode later | **Commerce.** Target: during 2027. Switched on with one setting, with no redesign and no rebuild, except the items in "Designed later" below. |
| EU price rules apply (Omnibus, 30-day lowest price) | yes, from the commerce switch. In catalog mode prices are not shown. Build the components now. |
| Shopify plan | Basic; payments stay off until the switch. |
| Planned apps | **At launch:** native Shopify contact form (requests, *Segnaposto e bomboniere*, corporate gifts); Shopify Email (news and seasonal updates); Google & YouTube (GA4) and Facebook & Instagram (Meta pixel), plus one custom pixel for the request-form Lead event (see Tracking below). **At the commerce switch:** Shopify Shipping (labels, see Shipping below); a product reviews app (chosen and designed at the switch, see "Designed later"). No e-invoicing app and no gift message (D-017, D-018). |
| Edge-case sizes | Scaled to this catalog (D-029): longest total *€ 1.234,56* (4 digits), at most 4 variants, plus a very long product name and the length test in the longest language. Replaces the generic 6-digit price in dev/docs/design-spec.md. |
| Out of scope for v1 | Subscriptions, wishlist, loyalty program, B2B portal, blog, pre-orders, harvest year on the storefront, review widgets (a Google reviews block may come later), gift message, gift cards, e-invoicing app. Large quantities, chef orders, place cards, favours and corporate gifts go through the request form. Recipes: v1.1 (see Content). Later ideas: field visits during flowering, derived products (liqueur, honey, biscuits). |

---

## Sales modes

The store must work in two modes, controlled by **one global theme setting** (`sales_mode: catalog | commerce`). Every purchase-related component is designed, built and tested in both states now, except the items in "Designed later". On switch day the only work is to flip the setting, turn on payments and shipping, and publish the policies.

| Element | Catalog mode (launch) | Commerce mode (2027) |
|---|---|---|
| Price | Hidden. Show *Prezzo su richiesta*. (The current site says *Prezzo non disponibile*: don't keep that wording.) Open: showing the list price in catalog mode depends on the accountant (D-020); if yes, catalog mode reuses the commerce price block next to *Richiedi informazioni*, with no new components. | Price, with unit price per gram. Omnibus 30-day lowest price when on sale. |
| Main CTA (product card, product page) | *Richiedi informazioni*. Opens the request form, pre-filled with product and format. | *Aggiungi al carrello* |
| Format selector (0.25 / 0.5 / 1 / 3 g) | Visible. The selected format goes into the request. | Visible. Sets the variant and the price. |
| Cart icon, cart drawer, cart page, checkout | Hidden and unreachable. `/cart` redirects to the request form. | Active |
| Stock / sold-out state | Not expected: the product is always available. Fallback only: *Esaurito*, with *Richiedi informazioni* as the CTA | Same fallback, plus a limit of 5 per format in the cart. At the limit: *Ti servono quantità maggiori? Richiedi un preventivo*, linking to the request form. |
| *Segnaposto e bomboniere*, corporate gifts | Request form only | Request form only (custom order, never in the cart) |
| Shipping and returns info on the product page | Hidden | Shown |
| Policies (shipping, returns, terms of sale) | Not published. Privacy and cookie policies only. | Published, linked in the footer and at checkout |
| Product structured data | Product without offer or price | Product with offer, price and availability |
| Reviews | Hidden (no reviews app yet) | Not designed in v1: designed at the switch, with the app (see "Designed later") |
| Customer accounts | Hidden: no account link in the header | Guest checkout allowed; `<shopify-account>` in the header |
| Request form | Main conversion: a *Chi sei?* selector (*Privato*, *Ristorante*, *Negozio*, *Evento*, *Regalo aziendale*), then name, surname, email, phone (optional), message, privacy consent. All requests reach one inbox (the store's sender address; the subject can't be changed): the request type is the first line of the email. Extra fields by type: *Privato*, *Ristorante*, *Negozio* → format and quantity (no separate product field); *Ristorante*, *Negozio*, *Regalo aziendale* → *Ragione sociale* (no invoice fields: see B2B below); *Evento* → event date, number of guests, personalisation wishes; *Regalo aziendale* → delivery date, number of pieces, personalisation wishes. A distinct success state (it is the Lead conversion, see Tracking). One form for the whole site, embedded with the right type preselected where needed. | Stays live for large quantities, restaurants, shops, events and corporate gifts |
| After a request | The farm replies by email within 2 working days and agrees pickup or delivery directly. The success state says so (*Cosa succede ora*); its final wording waits for the accountant (D-020). | Same, for requests |

**Regulatory note for the client (not design scope):** a registered farm business can sell its own products online under art. 4 of D.Lgs. 228/2001. Under paragraph 4-bis, it can start as soon as it sends a notice (SCIA) to the town where the farm is based. This may make the switch faster than expected. Check with the accountant, together with two questions raised in design step 0b (D-020): can the list price be shown in catalog mode, and does delivery paid remotely after an email request already count as distance selling (*vendita a distanza*)? Pickup at the farm is direct farm sale.

---

## Designed later

Items not designed in v1. The commerce switch needs no redesign and no rebuild except for these. Each one has a Decision log entry; add a row before leaving anything undesigned.

| Item | Designed when | Why | Decision |
|---|---|---|---|
| Product reviews (Rating Star, Product Rating, Reviews Section; 0-reviews state) | At the commerce switch, with the chosen app | No reviews app until then | D-015, D-038 |
| Recipes (Blog Listing and Blog Article templates) | v1.1 | Recipes are v1.1 content | D-039 |
| Product Gallery video and 3D states | When video or 3D assets exist | No assets today; v1 galleries are images only | D-040 |

---

## Directions to include

Directions that design step 1 must include among its five, adapted to the chosen rebranding (D-047).

**Categoria I — proof, not adjectives.** Kept from the first step 1 run (2026-12-11), which was undone to add the rebranding step.
- **Concept:** the site reads like the analysis sheet behind the jar. The strongest differentiator is the lab grade (ISO 3632 Categoria I, UNIMONT protocols, every harvest), so the proof becomes the interface. Figures explain the price: about 150 flowers and about 30 minutes of hand work per gram, 3–4 weeks of harvest.
- **Boldness in one place, the layout:** a ruled 12-column grid of labelled cells, like a datasheet or a seed-catalogue index card. Rules only where a cell holds a fact, never as editorial decoration (avoids the "broadsheet with hairline rules" cliché).
- **Signal:** one key fact per screen marked by a saffron-yellow fill, like a highlighter on a report. Never a highlighted word inside a headline.
- **Type idea:** a sans for statements plus a monospace for field labels, formats and figures (first run: IBM Plex Sans + IBM Plex Mono). Mono labels in sentence case, never all caps.
- **Shape:** radius 0, 1 px ink rules forming cells, square buttons, dense spacing.
- **Photography:** specimen views (jar front-on and from above, stigmas in macro), square crops inside cells with a caption that measures them (format, flowers, place, month); neutral white balance; landscapes as small evidence of place.
- **Motion:** mechanical, 120 ms state changes; one moment: the saffron highlight draws across the key fact once (scaleX 0 → 1, 400 ms).
- **First-run palette (to adapt):** white, lab grey #F1F3F5, lab ink #14202E, ink 70 #4A5563, saffron signal #F7C230, stigma red #B4202E.
- **Known risks:** clinical for gift buyers and ceremonies (the Regali pages need warmer photography inside the same grid); no analysis values may appear, so cells name what is measured, never the numbers.

---

## Brand brief

- **Who they are:**
  - **Family and history:**
    - Azienda Agricola Iachetta, a family farm in Montesarchio (BN), with more than 40 years of farming behind it.
    - The saffron is a young project inside it, started in 2020.
  - **Place:**
    - Fields at the foot of Monte Taburno, among old olive trees.
    - The Montesarchio castle and tower are on the skyline, and the Taburno ridge is behind.
    - Monte Taburno is part of the Taburno-Camposauro massif. Seen from Benevento, its profile looks like a sleeping woman: locally it is *la Dormiente del Sannio*.
  - **Method, as stated on their site:**
    - No herbicides, pesticides or chemicals.
    - Flowers hand-picked at dawn, while the petals are still closed.
    - Stigmas separated by hand (*mondatura*) and dried the same day, at a controlled temperature. They are dried, not toasted (*essiccato e non tostato*).
    - Sold only as whole stigmas (*stimmi interi*), never powder.
  - **Proof of quality:**
    - Lab-tested with UNIMONT protocols (University of Milan); the analysis is repeated every harvest. Site wording: *analizzato secondo i protocolli UNIMONT (Università di Milano)*, not "tested by UNIMONT" unless UNIMONT's own lab runs it (D-027).
    - Results put the saffron in ISO 3632 *Categoria I*, the top grade.
    - They say chefs choose it. Not used as a claim on the site (no names can back it, D-027): chefs are addressed directly on *Per ristoranti e negozi*.
  - **What makes them different:**
    - Lab-tested quality (a lab grade, not just "artisanal" claims).
    - A specific, photogenic place.
    - A real farming family.
    - Very small, traceable production.
- **Product category and price range:**
  - Product types:
    - *Zafferano in stimmi* in small glass jars. **Hero product:** 1 g jar. The 3 g jar is the large format for restaurants and frequent cooks.
    - *Segnaposto e bomboniere* for ceremonies (weddings, christenings, communions): saffron place cards and favours. A custom order, always through the request form. ("Bomboniere" is the word people search for.)
    - Corporate gifts (*regali aziendali*), mainly at Christmas: on request, through the same form.
    - For both: no product page with prices or options. The price is quoted by quantity.
    - Corporate gifts get a short *Regali aziendali* page in v1, same template as *Segnaposto e bomboniere*, with the form preselected on *Regalo aziendale* (D-023).
  - Price range:
    - Current prices: 0.25 g €8 (€32/g), 0.5 g €12 (€24/g), 1 g €24 (€24/g).
    - New prices (1 g capped at €26): 0.25 g **€8** (€32/g), 0.5 g **€14** (€28/g), 1 g **€26** (€26/g), 3 g **€72** (€24/g).
      - The price per gram falls as the jar grows, so the 1 g jar becomes the logical choice.
      - All four stay inside the market range for Italian stigmas and below the certified Category I producers checked (e.g. €45/g list price for 0.5 g).
    - Market reference: Italian saffron in whole stigmas retails at about €22–39/g (benchmarks from October 2026).
    - **Positioning: certified quality at an accessible price.** The 1 g jar is just below the closest competitor (Zafferano del Matese, €28), and the 3 g jar is below its €75 3 g jar. Both are well below organic certified producers (around €44/g).
    - *Segnaposto e bomboniere* and corporate gifts: priced by quantity, on request. Contact form only.
- **Catalog size:**
  - **Saffron: 1 product with 4 variants** (decided; the current site has 3 separate products and no 3 g).
    - One page carries all the shared content: story, quality grade, how to use, and reviews in commerce mode.
    - The price per gram can be compared at a glance.
    - The format choice goes straight into the request form.
    - Each variant has its own photo (the 3 g uses the 1 g photo for now) and its own URL (`?variant=`).
  - ***Segnaposto e bomboniere*:** a separate page with the request form embedded, *Evento* preselected; never a product with a price.
  - Collections: *Zafferano*. Its page shows one card per format (four cards, each linking to `?variant=`), so the formats can be compared at once (D-022). *Idee regalo* is a content page (v1.1, see Content), not a collection, unless gift boxes are added later. *Ricette* is content, not a collection.
  - Variant types: weight: 0.25 g, 0.5 g, 1 g, 3 g.
  - Larger quantities on request (the current site has a note pointing to the form).
  - Special cases:
    - **Always available.** The product is always on sale; there are no pre-orders.
      - Internal only, never shown on the storefront: the crocus flowers in October–November, and the new harvest goes on sale in March/April of the following year, after resting and after the lab analysis.
      - Saffron stored in the dark keeps its Category I grade for 24 months, so stock can cover the whole year.
    - **No harvest year on the storefront.** Not on product pages, cards, emails or structured data. (The lot number and best-before date stay on the physical label, as the law requires.)
    - **Christmas is the gifting peak.**
    - **Ceremony season:** May–September.
  - Product information the product page must carry:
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
- **Target audience:**
  - **Primary:**
    - Italian home cooks, 35–65, who care where their food comes from.
    - Ready to trade up from supermarket sachets.
    - They buy for risotto, pasta and holiday baking.
  - **Primary (professional):**
    - Chefs and restaurants (they say chefs choose it).
    - **Never name clients:** no restaurants, shops or fairs supplied are named anywhere on the site.
    - They want larger quantities and repeat orders, through the request form (*Ristorante* in the selector).
    - A short *Per ristoranti e negozi* page explains the offer for restaurants and shops (resellers).
  - **Secondary:**
    - Gift buyers, especially at Christmas.
    - Couples and families planning ceremonies (*segnaposto e bomboniere*).
    - Companies buying Christmas gifts.
    - Locals and visitors to the Sannio.
  - Traffic sources and devices: likely mostly mobile, from Instagram and Facebook (both linked in the footer), word of mouth and local events.
  - **Tracking** (D-030): GA4 through the Google & YouTube app, Meta pixel through the Facebook & Instagram app, and one custom pixel that sends a Lead event on request-form submission (`form_submitted`), with Marketing and Analytics consent required. Shopify's native cookie banner stays; its texts name analytics and marketing cookies. Launch gate: in the preview, after *Rifiuta*, nothing is sent; if the Google app still fires, GA4 moves to a custom pixel with Google Consent Mode set by hand.
- **Brand personality:** rooted, genuine, warm, precise, unhurried.
- **Reference brands:** none.
- **What to avoid:**
  - Saffron category clichés:
    - leaning heavily on *oro rosso* (the current site uses it in its main line);
    - gold foil, faux-luxury black-and-gold;
    - "exotic" Middle-Eastern motifs;
    - stock risotto shots.
  - Generic Italian clichés: tricolore flags, checked tablecloths, burlap-and-twine kitsch.
    - The tricolore ribbon stays on the physical jar for registration/licence reasons. It is not a motif for the website or the design system.
  - Generic copy that could belong to any producer: *opera d'arte culinaria*, *sapore ineguagliabile*, *un tocco di magia*. Replace it with concrete facts: place, dawn harvest, same-day drying, lab grade.
  - Confusion with **Zafferano**, the Italian tableware and lighting design brand. "del Taburno" must always be present and legible. In the current logo it is tiny and nearly unreadable.
  - Health or medicinal claims (see legal below).
  - Looking like the rest of the category: almost every saffron site uses the same purple flowers, baskets and fields, in the same way.
- **Competitors** (sites analysed in December 2026; use them to differ from, not to copy):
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
- **Terminology:**
  - *Stimmi* is the main term in names, headings and labels (*Zafferano in stimmi*).
  - *Pistilli* stays in descriptions and SEO (titles, meta, alt text), because it is the word people search for.
- **Existing assets:**
  - **Source files:** the assets are in `dev/resources/`:
    - `media/foto/old/`: original photos from the current site;
    - `media/foto/new/`: new photos;
    - `media/logo/`: `logo.svg` and the circular stamp versions;
    - `media/vasetti/`: front shots of the 0.25 g, 0.5 g and 1 g jars, plus a top view;
    - `media/website-design/`: screenshots of the current site.
  - **Logo:**
    - Lilac crocus with three red stigmas, next to "Zafferano" in a red handwritten script, with "DEL TABURNO" in very small caps.
    - There is also a circular badge version: the crocus inside the ring text "ZAFFERANO DEL TABURNO".
    - The crocus mark is strong and simple; keep it.
    - **The logo files stay unchanged** (D-025). "DEL TABURNO" stays legible through size only: the horizontal logo has a minimum display width at which it is readable (measured in design step 3, mobile header included). Where that width doesn't fit, use the circular badge. The crocus alone only where the full name appears nearby (e.g. favicon).
    - Source files: `dev/resources/media/logo/`.
  - **Current palette** (sampled by eye from screenshots, approximate):
    - cream / butter yellow, header band: ~#FDEFC9
    - crimson / wine red, headings and buttons: ~#A62B3A
    - lilac, crocus mark: ~#B9A0D4
    - pale lavender, footer: ~#E8EAF5
    - lavender-grey, bottom bar: ~#BCC1D8
    - The three product colours (crocus violet, stigma red, saffron yellow) are already the basis. Keep them, but refine them into a coherent system.
    - For the directions (D-026): the three hues are anchors, not fixed values. Directions differ in which hue leads, the proportions and the neutrals; at least three of the five use no cream background.
  - **Current typefaces:**
    - Headings: a bold brush script.
    - Body: a neutral grotesque (Inter or similar).
    - The script is used for every heading and becomes heavy and hard to read in long titles. Recommended: keep script only for the wordmark or rare accents.
  - **Current layout motifs:**
    - wavy section dividers;
    - blob-shaped image masks;
    - centred split navigation around the logo.
    - Note: the menu has a broken placeholder item, *emptyo*.
    - None of these motifs, the brush-script headings or the cream band carries over by default; only the crocus mark is guaranteed continuity (D-026).
  - **Photography** (own, mostly smartphone, natural light; usable with editing):
    - **Direction:** hero images show the place (the castle, olive trees, the Taburno ridge at dawn), which no competitor has. Flowers and baskets are supporting images, not the opening ones.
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
      - people at harvest;
      - the drying step;
      - gift packaging, *segnaposto e bomboniere*.
    - Design doesn't wait for them (D-031): existing photos, plus placeholders at the real aspect ratios for missing shots. The Imagery artboard carries a shot list (subject, ratio, light, crop) for the client's photographer.
    - Originals: in `dev/resources/media/foto/`.
    - **Product photos:** the jar shots in `dev/resources/media/vasetti/` (front of the 0.25 g, 0.5 g and 1 g jars, plus a top view) are the official product photos. The 3 g variant uses the 1 g photo (`vasetto-1-fronte.jpg`) for now, until it has its own shot. They are on a wood-effect background, not on a neutral or cut-out one. Product cards and the product gallery must look good with that background.
  - **Packaging:**
    - Small hexagonal glass jar with a gold lid.
    - Tricolore ribbon.
    - Crimson card tag with the crocus mark.
    - Printed label (legal info, lot, TMC).
    - **To add:** a QR code on the card tag, linking to the *Come si usa* page.
  - **Content:**
    - No recipes or blog posts exist; the old menu items were empty.
    - v1:
      - the how-to-use guide on the product page;
      - a short *Chi siamo* page;
      - a ***Dal fiore al vasetto* page**: the year in the field told as a calendar (corms in the ground, flowering, dawn harvest, *mondatura*, drying), with no year named.
        - Use numbers, which explain the price better than adjectives. Reference figures, always written as approximate (*circa*):
          - **about 150 flowers per gram**, i.e. about 450 stigmas (the figure in UNIMONT's good-practice guide; other sources give 120–200);
          - **about 30 minutes of hand work per gram**, picking and *mondatura* together (common estimate: about 500 hours per kg);
          - **about 3–4 weeks of harvest**, between late October and November; each flower wilts within a day or two, so it is picked at dawn, every day.
        - These are general figures, not the farm's own measurements. If the farm's own figures differ, use those instead.
      - a ***Il territorio* page**:
        - *la Dormiente del Sannio*, the Montesarchio castle, the olive trees;
        - pairings with the local wines (Aglianico del Taburno, Falanghina), reused later in the recipes.
      - a ***Qualità* page**: what ISO 3632 measures (colour, aroma and bitterness, i.e. crocin, safranal and picrocrocin), what Category I means, and that the saffron is tested with UNIMONT protocols (University of Milan). No analysis values and no certificate;
      - a short **FAQ** (5–6 questions): stimmi or powder, how much to use, storage, why it costs so much.
        - The longest answer is **how to recognise real saffron**: powders can be cut with turmeric, calendula, beetroot or colourings, while whole stigmas cannot be faked so easily.
      - a ***Come si usa* page**, reached from the QR code on the jar tag (see Packaging): the three steps and the doses for each format. It is written for people who received the jar as a gift.
      - **captions on the gallery** (the current *Qualche scatto rubato alla natura*): one line per photo saying where, when and what it shows;
      - a *Per ristoranti e negozi* page;
      - a *Segnaposto e bomboniere* page;
      - a *Regali aziendali* page (D-023).
    - **Navigation** (D-024):
      - main menu: *Zafferano* (collection) · *La nostra storia* (*Dal fiore al vasetto*, *Qualità*, *Il territorio*, *Chi siamo*) · *Regali* (*Segnaposto e bomboniere*, *Regali aziendali*) · *Per ristoranti e negozi* · *Contatti*;
      - footer: also *FAQ*, *Come si usa* and the legal pages;
      - contact always in the header and the footer.
    - v1.1:
      - **recipes by course** (*antipasti*, *primi*, *secondi*, *dolci*), well beyond risotto, each with a Sannio wine pairing.
      - a ***Idee regalo* page** for occasions (Christmas, ceremonies, corporate gifts), leading to the request form with the right type preselected.
  - **Platform:**
    - The current site is WordPress, not accessible. Nothing can be exported.
    - Content is rewritten from the screenshots.
    - Set up Shopify redirects for the known old URLs, e.g. `/prodotto/zafferano-in-pistilli-da-025-grammi/` and `/prodotto/zafferano-in-pistilli-da-1-grammo/`. Each one goes to the product with the matching variant.
  - **Contacts:**
    - Use only info@zafferanodeltaburno.it.
    - Retire the Gmail address from the site.
- **Shipping and legal specifics:**
  - **Online sales permission.** None today; see "Sales modes".
  - **Food labelling.**
    - Labels must meet EU Reg. 1169/2011: name, net quantity, best-before date, lot, name and address of the food business operator, origin.
    - In commerce mode the product page must show the mandatory information before purchase.
  - **Claims.**
    - Remove the medicinal claim on the current product page (*proprietà … medicinali*). Health claims not authorised under EU Reg. 1924/2006 are not allowed.
    - *Senza prodotti chimici / metodi naturali* is fine. Don't say *biologico* / organic without certification.
    - Show *Categoria I* only while it is backed by a current analysis. The analysis is kept on file, not published.
  - **Privacy.** The request form needs the GDPR consent checkbox (already present) and a link to the privacy policy.
  - **Shipping** (commerce mode):
    - Small, light, non-perishable parcels.
    - Italy only.
    - **Carrier: Poste Italiane through Shopify Shipping.**
      - Labels are made inside Shopify, at Shopify's pre-negotiated rates, with no extra app and no contract.
      - Parcels can be dropped at any post office near Montesarchio.
    - **Packing:** the jar is glass. Use a small, padded, branded box, sized to fit one to three jars.
    - **Free-shipping threshold:** €30 (e.g. a 1 g jar plus a 0.25 g jar). Competitors set it between €15 and €30.
  - **B2B.** Italian business customers need e-invoices through SDI (D-018):
    - online checkout is for consumers only, with Shopify's native *Codice Fiscale* and *PEC* fields;
    - every business order (restaurants, shops, corporate gifts) goes through the request form;
    - invoice data (P.IVA, SDI code or PEC) is collected by email when the quote is confirmed, not on the form;
    - no e-invoicing app: invoicing stays with the accountant.
  - No age checks, restricted destinations or hazardous goods.
